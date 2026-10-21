import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class EnvironmentScreen extends StatelessWidget {

  const EnvironmentScreen({super.key});

  @override
  Widget build(BuildContext context) {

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

    return Scaffold(

      backgroundColor: const Color(0xFF0F2027),

      appBar: AppBar(

        title: const Text(
          "Environment",
          style: TextStyle(color: Colors.white),
        ),

        backgroundColor: Colors.transparent,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 20),

            /// WEATHER CARD
            _glassCard(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Row(

                    children: const [

                      Icon(
                        Icons.wb_sunny,
                        color: Colors.orangeAccent,
                        size: 45,
                      ),

                      SizedBox(width: 12),

                      Text(
                        "Live Weather",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Temperature: 32°C",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Condition: Sunny",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Humidity: 48%",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fade(duration: 700.ms)
                .slideY(begin: 0.2),

            const SizedBox(height: 30),

            /// AQI CARD
            _glassCard(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Row(

                    children: [

                      Icon(
                        Icons.warning,
                        color: Colors.white,
                      ),

                      SizedBox(width: 10),

                      Text(
                        "Air Quality Index",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  Container(

                    padding:
                    const EdgeInsets.all(18),

                    decoration: BoxDecoration(

                      color:
                      aqiColor.withOpacity(0.2),

                      borderRadius:
                      BorderRadius.circular(18),
                    ),

                    child: Row(

                      children: [

                        Icon(
                          Icons.circle,
                          color: aqiColor,
                          size: 18,
                        ),

                        const SizedBox(width: 12),

                        Text(
                          "AQI: $aqi ($aqiStatus)",

                          style: TextStyle(
                            color: aqiColor,
                            fontSize: 18,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(

                    aqi <= 50
                        ? "Air quality is healthy today."
                        : aqi <= 100
                        ? "Sensitive people should reduce outdoor activity."
                        : "Pollution level is high. Avoid unnecessary travel.",

                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fade(duration: 700.ms)
                .slideX(begin: -0.2),

            const SizedBox(height: 30),

            /// ECO TIPS
            _glassCard(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: const [

                  Text(
                    "Eco Recommendations",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "• Use public transport during high AQI days.",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  SizedBox(height: 12),

                  Text(
                    "• Avoid unnecessary fuel consumption.",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  SizedBox(height: 12),

                  Text(
                    "• Save electricity during peak hours.",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  SizedBox(height: 12),

                  Text(
                    "• Plant more trees to offset carbon emissions.",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fade(duration: 700.ms)
                .slideY(begin: 0.3),

            const SizedBox(height: 40),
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

          padding:
          const EdgeInsets.all(20),

          decoration: BoxDecoration(

            color:
            Colors.white.withOpacity(0.08),

            borderRadius:
            BorderRadius.circular(20),

            border: Border.all(
              color: Colors.white24,
            ),
          ),

          child: child,
        ),
      ),
    );
  }
}