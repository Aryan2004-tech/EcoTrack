import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/weather_service.dart';
import '../services/goal_service.dart';
import '../services/ai_recommendation_service.dart';
import '../services/storage_service.dart';
import '../models/emission_record.dart';
import '../services/badge_service.dart';
import '../services/pdf_service.dart';

class DashboardScreen extends StatefulWidget {
  final double emission;
  final double greenScore;
  final double carEmission;
  final double bikeEmission;
  final double electricityEmission;
  final double lpgEmission;

  const DashboardScreen({
    super.key,
    required this.emission,
    required this.greenScore,
    required this.carEmission,
    required this.bikeEmission,
    required this.electricityEmission,
    required this.lpgEmission,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  @override
  Widget build(BuildContext context) {

    final aiResult = AIRecommendationService.generateRecommendation(
      totalEmission: widget.emission,
      carEmission: widget.carEmission,
      bikeEmission: widget.bikeEmission,
      electricityEmission: widget.electricityEmission,
      lpgEmission: widget.lpgEmission,
    );

    final badge =
    BadgeService.getBadge(widget.emission);

    final categories = {
      "Car": widget.carEmission,
      "Bike": widget.bikeEmission,
      "Electricity": widget.electricityEmission,
      "LPG": widget.lpgEmission,
    };

    final highest =
    categories.entries.reduce(
          (a, b) => a.value > b.value ? a : b,
    );

    return Scaffold(

      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text(
          "Analytics Dashboard",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme:
        const IconThemeData(color: Colors.white),
      ),

      body: Container(

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF1B3A4B),
              Color(0xFF2C5364),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(

          child: FutureBuilder<List<EmissionRecord>>(

            future: StorageService.getRecords(),

            builder: (context, snapshot) {

              List<EmissionRecord> records =
                  snapshot.data ?? [];

              double improvement = 0;
              bool isImproved = false;

              if (records.length >= 2) {

                records.sort(
                      (a, b) =>
                      a.timestamp.compareTo(b.timestamp),
                );

                double latest =
                    records[records.length - 1].emission;

                double previous =
                    records[records.length - 2].emission;

                if (previous > 0) {

                  improvement =
                      ((previous - latest) / previous) * 100;

                  isImproved = latest < previous;
                }
              }

              return SingleChildScrollView(

                padding:
                const EdgeInsets.all(20),

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    const SizedBox(height: 20),

                    /// TOTAL CARD
                    _glassCard(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "Total Monthly Emission",
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "${widget.emission.toStringAsFixed(2)} kg CO₂",

                            style:
                            const TextStyle(
                              fontSize: 28,
                              fontWeight:
                              FontWeight.bold,
                              color: Colors.white,
                            ),
                          )
                              .animate()
                              .fade(
                            duration: 700.ms,
                          )
                              .slideY(begin: 0.3),

                        ],
                      ),
                    )
                        .animate()
                        .fade(duration: 700.ms)
                        .scale(),

                    const SizedBox(height: 30),

                    /// PIE CHART
                    const Text(
                      "Emission Distribution",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    _glassCard(

                      child: Row(

                        children: [

                          Expanded(
                            flex: 2,

                            child: SizedBox(
                              height: 220,

                              child: PieChart(

                                PieChartData(

                                  centerSpaceRadius:
                                  40,

                                  sections: [

                                    PieChartSectionData(
                                      value: widget
                                          .carEmission,
                                      color:
                                      Colors.blue,
                                      title: "",
                                    ),

                                    PieChartSectionData(
                                      value: widget
                                          .bikeEmission,
                                      color:
                                      Colors.orange,
                                      title: "",
                                    ),

                                    PieChartSectionData(
                                      value: widget
                                          .electricityEmission,
                                      color:
                                      Colors.green,
                                      title: "",
                                    ),

                                    PieChartSectionData(
                                      value: widget
                                          .lpgEmission,
                                      color:
                                      Colors.red,
                                      title: "",
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 20),

                          Expanded(

                            child: Column(

                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                              children: [

                                _legendItem(
                                    "Car",
                                    Colors.blue),

                                const SizedBox(
                                    height: 12),

                                _legendItem(
                                    "Bike",
                                    Colors.orange),

                                const SizedBox(
                                    height: 12),

                                _legendItem(
                                    "Electricity",
                                    Colors.green),

                                const SizedBox(
                                    height: 12),

                                _legendItem(
                                    "LPG",
                                    Colors.red),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fade(duration: 700.ms)
                        .slideY(begin: 0.2),

                    const SizedBox(height: 30),

                    /// STATISTICS
                    _glassCard(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(
                            "Green Score: ${widget.greenScore.toStringAsFixed(0)}",

                            style:
                            const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "Highest Source: ${highest.key}",

                            style:
                            const TextStyle(
                              color:
                              Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fade(duration: 700.ms)
                        .slideX(begin: -0.2),

                    const SizedBox(height: 30),

                    /// MONTHLY PROGRESS
                    _glassCard(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "Monthly Progress",

                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                              FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(

                            records.length < 2
                                ? "Add more emission records to track progress"
                                : isImproved
                                ? "Excellent! Your emission decreased by ${improvement.toStringAsFixed(1)}%"
                                : "Your emission increased by ${improvement.abs().toStringAsFixed(1)}%",

                            style: TextStyle(
                              color: isImproved
                                  ? Colors
                                  .greenAccent
                                  : Colors.redAccent,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fade(duration: 700.ms)
                        .slideX(begin: 0.2),

                    const SizedBox(height: 30),
                    const SizedBox(height: 30),

                    /// WEATHER CARD
                    FutureBuilder<Map<String, dynamic>>(

                      future: WeatherService.fetchWeather(),

                      builder: (context, weatherSnapshot) {

                        if (!weatherSnapshot.hasData) {

                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        final weather = weatherSnapshot.data!;

                        final int aqi = 120;

                        Color aqiColor =
                        aqi <= 50
                            ? Colors.green
                            : aqi <= 100
                            ? Colors.orange
                            : Colors.red;

                        String aqiStatus =
                        aqi <= 50
                            ? "Good"
                            : aqi <= 100
                            ? "Moderate"
                            : "Dangerous";

                        IconData weatherIcon =
                        weather["condition"]
                            .toString()
                            .contains("Rain")
                            ? Icons.thunderstorm
                            : weather["condition"]
                            .toString()
                            .contains("Cloud")
                            ? Icons.cloud
                            : Icons.wb_sunny;

                        Color weatherColor =
                        weather["condition"]
                            .toString()
                            .contains("Rain")
                            ? Colors.blueAccent
                            : Colors.orangeAccent;

                        return _glassCard(

                          child: Column(

                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              Row(

                                children: [

                                  Icon(
                                    weatherIcon,
                                    color: weatherColor,
                                    size: 45,
                                  ),

                                  const SizedBox(width: 10),

                                  const Text(
                                    "Weather & Environment",

                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              Text(
                                "Temperature: ${weather["temp"]}°C",

                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Text(
                                "Condition: ${weather["condition"]}",

                                style: const TextStyle(
                                  color: Colors.white70,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Text(
                                "Humidity: ${weather["humidity"]}%",

                                style: const TextStyle(
                                  color: Colors.white70,
                                ),
                              ),

                              const SizedBox(height: 20),

                              Container(

                                padding: const EdgeInsets.all(12),

                                decoration: BoxDecoration(
                                  color: aqiColor.withOpacity(0.2),
                                  borderRadius:
                                  BorderRadius.circular(15),
                                ),

                                child: Row(

                                  children: [

                                    Icon(
                                      Icons.warning,
                                      color: aqiColor,
                                    ),

                                    const SizedBox(width: 10),

                                    Text(
                                      "AQI: $aqi ($aqiStatus)",

                                      style: TextStyle(
                                        color: aqiColor,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 15),

                              const Text(
                                "Eco Tip: Use public transport during high pollution days.",

                                style: TextStyle(
                                  color: Colors.greenAccent,
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fade(duration: 700.ms)
                            .slideY(begin: 0.2);
                      },
                    ),

                    const SizedBox(height: 30),

                    /// AI ANALYSIS
                    _glassCard(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Row(
                            children: const [

                              Icon(
                                Icons.psychology,
                                color: Colors.white,
                              ),

                              SizedBox(width: 8),

                              Text(
                                "AI Sustainability Analysis",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Priority: ${aiResult["priority"]}",

                            style:
                            const TextStyle(
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            aiResult["mainAdvice"]!,

                            style:
                            const TextStyle(
                              color:
                              Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fade(duration: 700.ms)
                        .slideY(begin: 0.2),

                    const SizedBox(height: 30),

                    /// GOAL TRACKER
                    FutureBuilder<double>(

                      future:
                      GoalService.getGoal(),

                      builder:
                          (context, goalSnapshot) {

                        double goal =
                            goalSnapshot.data ??
                                100;

                        double progress =
                        (1 -
                            (widget.emission /
                                goal))
                            .clamp(0, 1);

                        return _glassCard(

                          child: Column(

                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                            children: [

                              const Text(
                                "Carbon Reduction Goal",

                                style: TextStyle(
                                  color:
                                  Colors.white,
                                  fontSize: 18,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              const SizedBox(
                                  height: 15),

                              Text(
                                "Target: ${goal.toStringAsFixed(1)} kg CO₂",

                                style:
                                const TextStyle(
                                  color: Colors
                                      .white70,
                                ),
                              ),

                              const SizedBox(
                                  height: 10),

                              LinearProgressIndicator(
                                value: progress,
                                minHeight: 12,
                                borderRadius:
                                BorderRadius
                                    .circular(10),
                                backgroundColor:
                                Colors.white24,
                                color: Colors
                                    .greenAccent,
                              ),

                              const SizedBox(
                                  height: 15),

                              Text(
                                "${(progress * 100).toStringAsFixed(1)}% Goal Achieved",

                                style:
                                const TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),

                              const SizedBox(
                                  height: 15),

                              SizedBox(

                                width:
                                double.infinity,

                                child:
                                ElevatedButton(

                                  onPressed: () {
                                    _showGoalDialog(
                                        context);
                                  },

                                  child: const Text(
                                    "Set New Goal",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fade(
                            duration:
                            700.ms)
                            .slideY(
                            begin: 0.2);
                      },
                    ),

                    const SizedBox(height: 30),

                    /// BADGE
                    _glassCard(

                      child: Column(

                        children: [

                          Text(
                            badge["icon"],
                            style:
                            const TextStyle(
                              fontSize: 55,
                            ),
                          ),

                          const SizedBox(
                              height: 10),

                          Text(
                            badge["title"],

                            style:
                            const TextStyle(
                              color:
                              Colors.white,
                              fontSize: 22,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          const SizedBox(
                              height: 10),

                          Text(
                            badge["message"],

                            textAlign:
                            TextAlign.center,

                            style:
                            const TextStyle(
                              color:
                              Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fade(duration: 700.ms)
                        .scale(),

                    const SizedBox(height: 30),

                    /// EXPORT PDF
                    SizedBox(

                      width: double.infinity,

                      child:
                      ElevatedButton.icon(

                        style:
                        ElevatedButton
                            .styleFrom(
                          padding:
                          const EdgeInsets
                              .symmetric(
                            vertical: 16,
                          ),
                          backgroundColor:
                          Colors.greenAccent,
                          foregroundColor:
                          Colors.black,
                        ),

                        icon: const Icon(
                          Icons.picture_as_pdf,
                        ),

                        label: const Text(
                          "Export PDF Report",

                          style: TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        onPressed: () async {

                          final history =
                          await StorageService
                              .getRecords();

                          final file =
                          await PDFService
                              .generateReport(
                            emission:
                            widget.emission,
                            greenScore:
                            widget.greenScore,
                            history: history,
                          );

                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                "PDF Saved: ${file.path}",
                              ),
                            ),
                          );
                        },
                      ),
                    )
                        .animate()
                        .fade(duration: 700.ms)
                        .slideY(begin: 0.3),

                    const SizedBox(height: 40),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _showGoalDialog(
      BuildContext context) {

    final controller =
    TextEditingController();

    showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          title:
          const Text("Set Carbon Goal"),

          content: TextField(

            controller: controller,

            keyboardType:
            TextInputType.number,

            decoration:
            const InputDecoration(
              hintText:
              "Enter target emission",
            ),
          ),

          actions: [

            TextButton(

              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancel"),
            ),

            ElevatedButton(

              onPressed: () async {

                double goal =
                    double.tryParse(
                        controller.text) ??
                        100;

                await GoalService.saveGoal(
                    goal);

                if (mounted) {
                  setState(() {});
                }

                Navigator.pop(context);
              },

              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  Widget _legendItem(
      String title,
      Color color,
      ) {

    return Row(

      children: [

        Container(
          width: 14,
          height: 14,

          decoration: BoxDecoration(
            color: color,
            borderRadius:
            BorderRadius.circular(4),
          ),
        ),

        const SizedBox(width: 8),

        Text(
          title,

          style: const TextStyle(
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _glassCard({
    required Widget child,
  }) {

    return ClipRRect(

      borderRadius:
      BorderRadius.circular(20),

      child: BackdropFilter(

        filter: ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),

        child: Container(

          width: double.infinity,

          padding:
          const EdgeInsets.all(20),

          decoration: BoxDecoration(

            color:
            Colors.white.withOpacity(0.10),

            borderRadius:
            BorderRadius.circular(20),

            border: Border.all(
              color:
              Colors.white.withOpacity(0.20),
            ),
          ),

          child: child,
        ),
      ),
    );
  }
}