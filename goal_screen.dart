import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';

class GoalScreen extends StatefulWidget {

  const GoalScreen({super.key});

  @override
  State<GoalScreen> createState() =>
      _GoalScreenState();
}

class _GoalScreenState
    extends State<GoalScreen> {

  double goal = 100;

  double currentEmission = 48;

  @override
  Widget build(BuildContext context) {

    double progress =
    (1 - (currentEmission / goal))
        .clamp(0, 1);

    return Scaffold(

      backgroundColor:
      const Color(0xFF0F2027),

      appBar: AppBar(

        title: const Text(
          "Carbon Goals",
          style: TextStyle(
            color: Colors.white,
          ),
        ),

        backgroundColor:
        Colors.transparent,
      ),

      body: SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 20),

            /// GOAL PROGRESS
            _glassCard(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    "Goal Progress",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Center(

                    child:
                    SleekCircularSlider(

                      min: 0,
                      max: 100,

                      initialValue:
                      progress * 100,

                      appearance:
                      CircularSliderAppearance(

                        size: 180,

                        customColors:
                        CustomSliderColors(

                          progressBarColor:
                          Colors.greenAccent,

                          trackColor:
                          Colors.white24,

                          dotColor:
                          Colors.green,
                        ),

                        customWidths:
                        CustomSliderWidths(

                          progressBarWidth:
                          15,

                          trackWidth: 8,
                        ),

                        infoProperties:
                        InfoProperties(

                          mainLabelStyle:
                          const TextStyle(

                            color:
                            Colors.white,

                            fontSize: 28,

                            fontWeight:
                            FontWeight.bold,
                          ),

                          modifier:
                              (double value) {

                            return "${value.toStringAsFixed(0)}%";
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "Target Emission: ${goal.toStringAsFixed(1)} kg CO₂",

                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Current Emission: ${currentEmission.toStringAsFixed(1)} kg CO₂",

                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(

                    width: double.infinity,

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
                .fade(duration: 700.ms)
                .scale(),

            const SizedBox(height: 30),

            /// ACHIEVEMENTS
            _glassCard(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    "Achievements",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  _achievementTile(
                    "🌱 Eco Beginner",
                    "Completed first carbon analysis",
                  ),

                  _achievementTile(
                    "⚡ Energy Saver",
                    "Reduced electricity usage",
                  ),

                  _achievementTile(
                    "🏆 Green Warrior",
                    "Maintained low emissions",
                  ),
                ],
              ),
            )
                .animate()
                .fade(duration: 700.ms)
                .slideX(begin: -0.2),

            const SizedBox(height: 30),

            /// ECO STREAK
            _glassCard(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: const [

                  Text(
                    "Sustainability Streak",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  Row(

                    children: [

                      Text(
                        "🔥",

                        style:
                        TextStyle(fontSize: 40),
                      ),

                      SizedBox(width: 15),

                      Text(
                        "12 Days Eco Streak",

                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 20,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Keep reducing emissions daily to maintain your streak.",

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

  Widget _achievementTile(
      String title,
      String subtitle,
      ) {

    return Container(

      margin:
      const EdgeInsets.only(bottom: 15),

      padding:
      const EdgeInsets.all(15),

      decoration: BoxDecoration(

        color: Colors.white10,

        borderRadius:
        BorderRadius.circular(15),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            subtitle,

            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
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
          const Text("Set New Goal"),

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

              child:
              const Text("Cancel"),
            ),

            ElevatedButton(

              onPressed: () {

                setState(() {

                  goal =
                      double.tryParse(
                          controller.text) ??
                          100;
                });

                Navigator.pop(context);
              },

              child:
              const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  Widget _glassCard({
    required Widget child,
  }) {

    return ClipRRect(

      borderRadius:
      BorderRadius.circular(20),

      child: BackdropFilter(

        filter:
        ImageFilter.blur(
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
              color:
              Colors.white24,
            ),
          ),

          child: child,
        ),
      ),
    );
  }
}