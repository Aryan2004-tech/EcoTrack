import 'dart:ui';

import 'package:flutter/material.dart';

import '../services/location_service.dart';
import 'result_screen.dart';

class CarbonInputScreen extends StatefulWidget {
  const CarbonInputScreen({super.key});

  @override
  State<CarbonInputScreen> createState() =>
      _CarbonInputScreenState();
}

class _CarbonInputScreenState
    extends State<CarbonInputScreen> {
  final TextEditingController carController =
  TextEditingController();

  final TextEditingController bikeController =
  TextEditingController();

  final TextEditingController electricityController =
  TextEditingController();

  final TextEditingController lpgController =
  TextEditingController();

  String selectedLocation = "Delhi";

  @override
  void initState() {
    super.initState();

    carController.addListener(_updateEstimate);
    bikeController.addListener(_updateEstimate);
    electricityController.addListener(_updateEstimate);
    lpgController.addListener(_updateEstimate);
  }

  @override
  void dispose() {
    carController.dispose();
    bikeController.dispose();
    electricityController.dispose();
    lpgController.dispose();

    super.dispose();
  }

  void _updateEstimate() {
    if (mounted) {
      setState(() {});
    }
  }

  double _getValue(
      TextEditingController controller,
      ) {
    return double.tryParse(
      controller.text,
    ) ??
        0;
  }

  double get _electricityFactor {
    return LocationService.locations
        .firstWhere(
          (location) =>
      location.name == selectedLocation,
    )
        .electricityFactor;
  }

  double get _carEmission =>
      _getValue(carController) * 0.21;

  double get _bikeEmission =>
      _getValue(bikeController) * 0.09;

  double get _electricityEmission =>
      _getValue(electricityController) *
          _electricityFactor;

  double get _lpgEmission =>
      _getValue(lpgController) * 2.98;

  double get _totalEmission =>
      _carEmission +
          _bikeEmission +
          _electricityEmission +
          _lpgEmission;

  void _resetFields() {
    carController.clear();
    bikeController.clear();
    electricityController.clear();
    lpgController.clear();

    setState(() {
      selectedLocation = "Delhi";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Calculator reset successfully",
        ),
      ),
    );
  }

  void _calculate() {
    if (carController.text.isEmpty &&
        bikeController.text.isEmpty &&
        electricityController.text.isEmpty &&
        lpgController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter at least one value",
          ),
        ),
      );

      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          emission: _totalEmission,
          car: _getValue(carController),
          bike: _getValue(bikeController),
          electricity:
          _getValue(electricityController),
          lpg: _getValue(lpgController),
          locationName: selectedLocation,
          electricityEmission:
          _electricityEmission,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFF0F2027),

      appBar: AppBar(
        backgroundColor:
        const Color(0xFF0F2027),

        elevation: 0,

        centerTitle: true,

        title: const Text(
          "Carbon Calculator",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        actions: [
          IconButton(
            tooltip: "Reset Calculator",

            icon: const Icon(
              Icons.refresh,
              color: Colors.white,
            ),

            onPressed: _resetFields,
          ),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF162B33),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          top: false,

          child: SingleChildScrollView(
            padding:
            const EdgeInsets.fromLTRB(
              20,
              20,
              20,
              30,
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                // HEADER
                const Text(
                  "Calculate your impact 🌍",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Enter your estimated monthly usage below.",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 28),

                // TRANSPORTATION
                const Text(
                  "Transportation",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 14),

                _inputCard(
                  icon:
                  Icons.directions_car,
                  title: "Car",
                  subtitle:
                  "Distance travelled per month",
                  unit: "KM",
                  controller:
                  carController,
                ),

                _inputCard(
                  icon:
                  Icons.motorcycle,
                  title: "Bike",
                  subtitle:
                  "Distance travelled per month",
                  unit: "KM",
                  controller:
                  bikeController,
                ),

                const SizedBox(height: 20),

                // HOME ENERGY
                const Text(
                  "Home Energy",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 14),

                _inputCard(
                  icon: Icons.bolt,
                  title: "Electricity",
                  subtitle:
                  "Monthly electricity consumption",
                  unit: "Units",
                  controller:
                  electricityController,
                ),

                _inputCard(
                  icon:
                  Icons.local_fire_department,
                  title: "LPG",
                  subtitle:
                  "Monthly LPG consumption",
                  unit: "KG",
                  controller:
                  lpgController,
                ),

                const SizedBox(height: 20),

                // LOCATION
                const Text(
                  "Location",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 14),

                _glassCard(
                  child: DropdownButtonFormField<String>(
                    value: selectedLocation,

                    // IMPORTANT: Prevent horizontal overflow
                    isExpanded: true,

                    dropdownColor: const Color(
                      0xFF203A43,
                    ),

                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                    ),

                    decoration: const InputDecoration(
                      prefixIcon: Icon(
                        Icons.location_on,
                        color: Colors.greenAccent,
                      ),

                      labelText: "Select State",

                      labelStyle: TextStyle(
                        color: Colors.white70,
                      ),

                      border: InputBorder.none,

                      enabledBorder: InputBorder.none,

                      focusedBorder: InputBorder.none,
                    ),

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),

                    items: LocationService.locations.map(
                          (location) {
                        return DropdownMenuItem<String>(
                          value: location.name,

                          child: Text(
                            location.name,

                            overflow: TextOverflow.ellipsis,

                            maxLines: 1,
                          ),
                        );
                      },
                    ).toList(),

                    onChanged: (value) {
                      if (value == null) return;

                      setState(() {
                        selectedLocation = value;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 30),

                // CALCULATE BUTTON
                SizedBox(
                  width:
                  double.infinity,

                  height: 56,

                  child:
                  ElevatedButton.icon(
                    onPressed:
                    _calculate,

                    icon: const Icon(
                      Icons.calculate,
                    ),

                    label: const Text(
                      "Calculate My Footprint",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      Colors.greenAccent,

                      foregroundColor:
                      Colors.black,

                      elevation: 4,

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                          16,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // SMALL FOOTER
                const Center(
                  child: Text(
                    "Your data stays on your device",
                    style: TextStyle(
                      color:
                      Colors.white38,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String unit,
    required TextEditingController controller,
  }) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 12,
      ),

      child: _glassCard(
        child: Row(
          children: [

            // ICON
            Container(
              width: 52,
              height: 52,

              decoration:
              BoxDecoration(
                color: Colors.greenAccent
                    .withValues(
                  alpha: 0.10,
                ),

                borderRadius:
                BorderRadius.circular(
                  15,
                ),
              ),

              child: Icon(
                icon,
                color:
                Colors.greenAccent,
                size: 27,
              ),
            ),

            const SizedBox(width: 14),

            // INPUT
            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  Text(
                    title,

                    style:
                    const TextStyle(
                      color:
                      Colors.white,

                      fontWeight:
                      FontWeight.bold,

                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    subtitle,

                    style:
                    const TextStyle(
                      color:
                      Colors.white54,

                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller:
                    controller,

                    keyboardType:
                    const TextInputType
                        .numberWithOptions(
                      decimal: true,
                    ),

                    style:
                    const TextStyle(
                      color:
                      Colors.white,

                      fontSize: 16,
                    ),

                    decoration:
                    InputDecoration(
                      hintText:
                      "Enter value",

                      hintStyle:
                      const TextStyle(
                        color:
                        Colors.white38,
                      ),

                      suffixText:
                      unit,

                      suffixStyle:
                      const TextStyle(
                        color:
                        Colors.greenAccent,

                        fontWeight:
                        FontWeight.bold,
                      ),

                      contentPadding:
                      const EdgeInsets
                          .symmetric(
                        vertical: 8,
                      ),

                      enabledBorder:
                      UnderlineInputBorder(
                        borderSide:
                        BorderSide(
                          color:
                          Colors.white
                              .withValues(
                            alpha: 0.15,
                          ),
                        ),
                      ),

                      focusedBorder:
                      const UnderlineInputBorder(
                        borderSide:
                        BorderSide(
                          color:
                          Colors.greenAccent,

                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
          width:
          double.infinity,

          padding:
          const EdgeInsets.all(16),

          decoration:
          BoxDecoration(
            // DARK GLASS STYLE
            color:
            const Color(0xFF203A43)
                .withValues(
              alpha: 0.70,
            ),

            borderRadius:
            BorderRadius.circular(
              20,
            ),

            border:
            Border.all(
              color:
              Colors.white
                  .withValues(
                alpha: 0.12,
              ),
            ),

            boxShadow: [
              BoxShadow(
                color:
                Colors.black
                    .withValues(
                  alpha: 0.15,
                ),

                blurRadius: 12,

                offset:
                const Offset(0, 5),
              ),
            ],
          ),

          child: child,
        ),
      ),
    );
  }
}