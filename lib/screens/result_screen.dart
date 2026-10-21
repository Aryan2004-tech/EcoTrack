import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:confetti/confetti.dart';

import 'dashboard_screen.dart';
import '../services/storage_service.dart';
import '../models/emission_record.dart';

class ResultScreen extends StatefulWidget {
  final double emission;
  final double car;
  final double bike;
  final double electricity;
  final double lpg;
  final String locationName;
  final double electricityEmission;

  const ResultScreen({
    super.key,
    required this.emission,
    required this.car,
    required this.bike,
    required this.electricity,
    required this.lpg,
    required this.locationName,
    required this.electricityEmission,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with TickerProviderStateMixin {
  late AnimationController _scoreController;
  late AnimationController _emissionController;

  late Animation<double> _scoreAnimation;
  late Animation<double> _emissionAnimation;

  late ConfettiController _confettiController;

  bool _recordSaved = false;

  // ================= GREEN SCORE =================

  double calculateGreenScore(double emission) {
    double score = 100 - (emission / 5);

    if (score < 0) score = 0;
    if (score > 100) score = 100;

    return score;
  }

  // ================= IMPACT =================

  String getRiskCategory(double emission) {
    if (emission < 150) {
      return "Low Impact";
    }

    if (emission < 300) {
      return "Moderate Impact";
    }

    return "High Impact";
  }

  Color getRiskColor(double emission) {
    if (emission < 150) {
      return Colors.greenAccent;
    }

    if (emission < 300) {
      return Colors.orangeAccent;
    }

    return Colors.redAccent;
  }

  IconData getRiskIcon(double emission) {
    if (emission < 150) {
      return Icons.eco;
    }

    if (emission < 300) {
      return Icons.warning_amber_rounded;
    }

    return Icons.local_fire_department;
  }

  // ================= EMISSION CALCULATIONS =================

  double get carEmission => widget.car * 0.21;

  double get bikeEmission => widget.bike * 0.09;

  double get lpgEmission => widget.lpg * 2.98;

  // ================= INIT =================

  @override
  void initState() {
    super.initState();

    final greenScore = calculateGreenScore(widget.emission);

    _scoreController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _emissionController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scoreAnimation = Tween<double>(
      begin: 0,
      end: greenScore,
    ).animate(
      CurvedAnimation(
        parent: _scoreController,
        curve: Curves.easeOutCubic,
      ),
    );

    _emissionAnimation = Tween<double>(
      begin: 0,
      end: widget.emission,
    ).animate(
      CurvedAnimation(
        parent: _emissionController,
        curve: Curves.easeOutCubic,
      ),
    );

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );

    _scoreController.forward();
    _emissionController.forward();

    _saveRecord();

    if (greenScore >= 80) {
      Timer(
        const Duration(seconds: 2),
            () {
          if (mounted) {
            _confettiController.play();
          }
        },
      );
    }
  }

  // ================= SAVE RECORD =================

  Future<void> _saveRecord() async {
    if (_recordSaved) return;

    _recordSaved = true;

    await StorageService.saveRecord(
      EmissionRecord(
        emission: widget.emission,
        date: DateTime.now().toString(),
        timestamp: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  // ================= PERCENTAGE =================

  double _percentage(double value) {
    if (widget.emission <= 0) return 0;

    return (value / widget.emission).clamp(0.0, 1.0);
  }

  // ================= ECO TIP =================

  String _getTip() {
    final emissions = {
      "Car": carEmission,
      "Bike": bikeEmission,
      "Electricity": widget.electricityEmission,
      "LPG": lpgEmission,
    };

    final highest = emissions.entries.reduce(
          (a, b) => a.value > b.value ? a : b,
    );

    switch (highest.key) {
      case "Car":
        return "Try carpooling, public transport, cycling, or walking for shorter trips.";

      case "Bike":
        return "Consider combining multiple trips to reduce unnecessary travel.";

      case "Electricity":
        return "Switch off unused appliances and use energy-efficient devices.";

      case "LPG":
        return "Use efficient cooking practices and avoid unnecessary fuel consumption.";

      default:
        return "Small sustainable choices can significantly reduce your footprint.";
    }
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    final greenScore = calculateGreenScore(widget.emission);
    final risk = getRiskCategory(widget.emission);
    final riskColor = getRiskColor(widget.emission);
    final riskIcon = getRiskIcon(widget.emission);

    return Scaffold(
      body: Stack(
        children: [
          // BACKGROUND
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F2027),
                  Color(0xFF203A43),
                  Color(0xFF2C5364),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                20,
                10,
                20,
                40,
              ),
              child: Column(
                children: [
                  // ================= HEADER =================

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),

                      const Expanded(
                        child: Text(
                          "Your Carbon Result",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 48),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // ================= TOTAL EMISSION =================

                  _glassCard(
                    child: Column(
                      children: [
                        const Text(
                          "Total Monthly Emission",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),

                        const SizedBox(height: 12),

                        AnimatedBuilder(
                          animation: _emissionAnimation,
                          builder: (context, child) {
                            return Text(
                              "${_emissionAnimation.value.toStringAsFixed(2)} kg CO₂",
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Based on $selectedLocationText",
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= GREEN SCORE + IMPACT =================

                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // GREEN SCORE

                        Expanded(
                          child: _glassCard(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Green Score",
                                  style: TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                const SizedBox(height: 15),

                                AnimatedBuilder(
                                  animation: _scoreAnimation,
                                  builder: (context, child) {
                                    return CircularPercentIndicator(
                                      radius: 60,
                                      lineWidth: 10,
                                      percent:
                                      (_scoreAnimation.value / 100)
                                          .clamp(0.0, 1.0),
                                      center: Text(
                                        _scoreAnimation.value
                                            .toStringAsFixed(0),
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      progressColor: Colors.greenAccent,
                                      backgroundColor: Colors.white24,
                                      circularStrokeCap:
                                      CircularStrokeCap.round,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // IMPACT

                        Expanded(
                          child: _glassCard(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  riskIcon,
                                  color: riskColor,
                                  size: 40,
                                ),

                                const SizedBox(height: 15),

                                const Text(
                                  "Impact",
                                  style: TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  risk,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: riskColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ================= BREAKDOWN =================

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Emission Breakdown",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  _glassCard(
                    child: Column(
                      children: [
                        _emissionRow(
                          icon: Icons.directions_car,
                          title: "Car",
                          value: carEmission,
                          color: Colors.blueAccent,
                        ),

                        _emissionRow(
                          icon: Icons.motorcycle,
                          title: "Bike",
                          value: bikeEmission,
                          color: Colors.orangeAccent,
                        ),

                        _emissionRow(
                          icon: Icons.bolt,
                          title: "Electricity",
                          value: widget.electricityEmission,
                          color: Colors.greenAccent,
                        ),

                        _emissionRow(
                          icon: Icons.local_fire_department,
                          title: "LPG",
                          value: lpgEmission,
                          color: Colors.redAccent,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ================= ECO TIP =================

                  _glassCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.lightbulb,
                          color: Colors.yellowAccent,
                          size: 35,
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Eco Tip",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                _getTip(),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ================= DASHBOARD BUTTON =================

                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      icon: const Icon(
                        Icons.dashboard,
                      ),
                      label: const Text(
                        "Open Dashboard",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DashboardScreen(
                              emission: widget.emission,
                              greenScore: greenScore,
                              carEmission: carEmission,
                              bikeEmission: bikeEmission,
                              electricityEmission:
                              widget.electricityEmission,
                              lpgEmission: lpgEmission,
                            ),
                          ),
                        );
                      },
                    ),
                  ),


                ],
              ),
            ),
          ),

          // ================= CONFETTI =================

          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              numberOfParticles: 15,
              gravity: 0.25,
            ),
          ),
        ],
      ),
    );
  }

  // ================= LOCATION TEXT =================

  String get selectedLocationText {
    return widget.locationName.isEmpty
        ? "your selected location"
        : widget.locationName;
  }

  // ================= EMISSION ROW =================

  Widget _emissionRow({
    required IconData icon,
    required String title,
    required double value,
    required Color color,
  }) {
    final percentage = _percentage(value);

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: color,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Text(
                "${value.toStringAsFixed(1)} kg",
                style: const TextStyle(
                  color: Colors.white70,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          LinearProgressIndicator(
            value: percentage,
            minHeight: 7,
            backgroundColor: Colors.white12,
            valueColor: AlwaysStoppedAnimation<Color>(
              color,
            ),
            borderRadius: BorderRadius.circular(10),
          ),

          const SizedBox(height: 5),

          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "${(percentage * 100).toStringAsFixed(1)}%",
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= GLASS CARD =================

  Widget _glassCard({
    required Widget child,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withValues(
              alpha: 0.10,
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Colors.white.withValues(
                alpha: 0.15,
              ),
            ),
          ),
          child: child,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scoreController.dispose();
    _emissionController.dispose();
    _confettiController.dispose();

    super.dispose();
  }
}