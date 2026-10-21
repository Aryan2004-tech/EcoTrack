import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String selectedPeriod = 'Month';

  final List<String> periods = [
    'Week',
    'Month',
    'Year',
  ];

  Map<String, double> get emissionData {
    switch (selectedPeriod) {
      case 'Week':
        return {
          'Car': 18,
          'Bike': 8,
          'Electricity': 15,
          'LPG': 10,
        };

      case 'Year':
        return {
          'Car': 420,
          'Bike': 150,
          'Electricity': 310,
          'LPG': 220,
        };

      default:
        return {
          'Car': 85,
          'Bike': 30,
          'Electricity': 60,
          'LPG': 45,
        };
    }
  }

  List<FlSpot> get trendData {
    switch (selectedPeriod) {
      case 'Week':
        return const [
          FlSpot(0, 15),
          FlSpot(1, 22),
          FlSpot(2, 18),
          FlSpot(3, 28),
          FlSpot(4, 20),
          FlSpot(5, 25),
          FlSpot(6, 17),
        ];

      case 'Year':
        return const [
          FlSpot(0, 320),
          FlSpot(1, 280),
          FlSpot(2, 350),
          FlSpot(3, 300),
          FlSpot(4, 380),
          FlSpot(5, 340),
          FlSpot(6, 410),
          FlSpot(7, 360),
          FlSpot(8, 390),
          FlSpot(9, 330),
          FlSpot(10, 370),
          FlSpot(11, 310),
        ];

      default:
        return const [
          FlSpot(0, 40),
          FlSpot(1, 35),
          FlSpot(2, 50),
          FlSpot(3, 30),
          FlSpot(4, 45),
          FlSpot(5, 28),
        ];
    }
  }

  List<String> get trendLabels {
    switch (selectedPeriod) {
      case 'Week':
        return [
          'Mon',
          'Tue',
          'Wed',
          'Thu',
          'Fri',
          'Sat',
          'Sun',
        ];

      case 'Year':
        return [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec',
        ];

      default:
        return [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
        ];
    }
  }

  double get totalEmission {
    return emissionData.values.fold(
      0,
          (sum, value) => sum + value,
    );
  }

  String get highestCategory {
    final sorted = emissionData.entries.toList()
      ..sort(
            (a, b) =>
            b.value.compareTo(a.value),
      );

    return sorted.first.key;
  }

  double get averageEmission {
    return totalEmission /
        emissionData.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFF0F2027),

      appBar: AppBar(
        title: const Text(
          'Analytics',
          style: TextStyle(
            color: Colors.white,
            fontWeight:
            FontWeight.bold,
          ),
        ),

        centerTitle: false,

        backgroundColor:
        Colors.transparent,

        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [
            const Text(
              'Track your carbon footprint',

              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),

            /// PERIOD SELECTOR
            Container(
              padding:
              const EdgeInsets.all(5),

              decoration: BoxDecoration(
                color:
                Colors.white.withOpacity(
                  0.08,
                ),

                borderRadius:
                BorderRadius.circular(16),
              ),

              child: Row(
                children:
                periods.map((period) {
                  final isSelected =
                      selectedPeriod ==
                          period;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedPeriod =
                              period;
                        });
                      },

                      child: AnimatedContainer(
                        duration:
                        const Duration(
                          milliseconds: 250,
                        ),

                        padding:
                        const EdgeInsets
                            .symmetric(
                          vertical: 12,
                        ),

                        decoration:
                        BoxDecoration(
                          color: isSelected
                              ? Colors
                              .greenAccent
                              : Colors
                              .transparent,

                          borderRadius:
                          BorderRadius
                              .circular(12),
                        ),

                        child: Text(
                          period,

                          textAlign:
                          TextAlign.center,

                          style: TextStyle(
                            color: isSelected
                                ? Colors.black
                                : Colors.white70,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 25),

            /// SUMMARY CARDS
            Row(
              children: [
                Expanded(
                  child: _summaryCard(
                    icon: Icons.eco,
                    title: 'Total CO₂',
                    value:
                    '${totalEmission.toStringAsFixed(0)} kg',
                    color:
                    Colors.greenAccent,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _summaryCard(
                    icon:
                    Icons.trending_up,
                    title: 'Average',
                    value:
                    '${averageEmission.toStringAsFixed(1)} kg',
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            _summaryCard(
              icon:
              Icons.local_fire_department,
              title: 'Highest Emission',
              value: highestCategory,
              color: Colors.orangeAccent,
              fullWidth: true,
            ),

            const SizedBox(height: 30),

            /// DISTRIBUTION TITLE
            const Text(
              'Emission Distribution',

              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Your emission sources',

              style: TextStyle(
                color: Colors.white54,
              ),
            ),

            const SizedBox(height: 15),

            _glassCard(
              child: Column(
                children: [
                  SizedBox(
                    height: 270,

                    child: PieChart(
                      PieChartData(
                        centerSpaceRadius: 65,

                        sectionsSpace: 3,

                        sections: [
                          PieChartSectionData(
                            value:
                            emissionData['Car'],
                            color:
                            Colors.blueAccent,
                            radius: 70,
                            title:
                            '${emissionData['Car']!.toStringAsFixed(0)}',
                            titleStyle:
                            const TextStyle(
                              color:
                              Colors.white,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          PieChartSectionData(
                            value:
                            emissionData['Bike'],
                            color:
                            Colors.orangeAccent,
                            radius: 70,
                            title:
                            '${emissionData['Bike']!.toStringAsFixed(0)}',
                            titleStyle:
                            const TextStyle(
                              color:
                              Colors.white,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          PieChartSectionData(
                            value: emissionData[
                            'Electricity'],
                            color:
                            Colors.greenAccent,
                            radius: 70,
                            title:
                            '${emissionData['Electricity']!.toStringAsFixed(0)}',
                            titleStyle:
                            const TextStyle(
                              color:
                              Colors.black,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          PieChartSectionData(
                            value:
                            emissionData['LPG'],
                            color:
                            Colors.redAccent,
                            radius: 70,
                            title:
                            '${emissionData['LPG']!.toStringAsFixed(0)}',
                            titleStyle:
                            const TextStyle(
                              color:
                              Colors.white,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 15,
                    runSpacing: 10,

                    alignment:
                    WrapAlignment.center,

                    children: [
                      _legend(
                        Colors.blueAccent,
                        'Car',
                      ),

                      _legend(
                        Colors.orangeAccent,
                        'Bike',
                      ),

                      _legend(
                        Colors.greenAccent,
                        'Electricity',
                      ),

                      _legend(
                        Colors.redAccent,
                        'LPG',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// TREND
            const Text(
              'Emission Trend',

              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              '$selectedPeriod emission overview',

              style: const TextStyle(
                color: Colors.white54,
              ),
            ),

            const SizedBox(height: 15),

            _glassCard(
              child: SizedBox(
                height: 280,

                child: LineChart(
                  LineChartData(
                    minY: 0,

                    gridData:
                    FlGridData(
                      show: true,

                      drawVerticalLine:
                      false,

                      horizontalInterval:
                      selectedPeriod ==
                          'Year'
                          ? 100
                          : 10,

                      getDrawingHorizontalLine:
                          (value) {
                        return FlLine(
                          color:
                          Colors.white12,
                          strokeWidth: 1,
                        );
                      },
                    ),

                    borderData:
                    FlBorderData(
                      show: false,
                    ),

                    titlesData:
                    FlTitlesData(
                      topTitles:
                      const AxisTitles(
                        sideTitles:
                        SideTitles(
                          showTitles: false,
                        ),
                      ),

                      rightTitles:
                      const AxisTitles(
                        sideTitles:
                        SideTitles(
                          showTitles: false,
                        ),
                      ),

                      leftTitles:
                      AxisTitles(
                        sideTitles:
                        SideTitles(
                          showTitles: true,

                          reservedSize: 42,

                          getTitlesWidget:
                              (value, meta) {
                            return Text(
                              value
                                  .toInt()
                                  .toString(),

                              style:
                              const TextStyle(
                                color:
                                Colors.white54,
                                fontSize: 10,
                              ),
                            );
                          },
                        ),
                      ),

                      bottomTitles:
                      AxisTitles(
                        sideTitles:
                        SideTitles(
                          showTitles: true,

                          interval: 1,

                          reservedSize: 35,

                          getTitlesWidget:
                              (value, meta) {
                            final index =
                            value.toInt();

                            if (index < 0 ||
                                index >=
                                    trendLabels
                                        .length) {
                              return const SizedBox();
                            }

                            return Padding(
                              padding:
                              const EdgeInsets
                                  .only(
                                top: 8,
                              ),

                              child: Text(
                                trendLabels[
                                index],

                                style:
                                const TextStyle(
                                  color:
                                  Colors.white54,
                                  fontSize: 10,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    lineTouchData:
                    LineTouchData(
                      enabled: true,

                      touchTooltipData:
                      LineTouchTooltipData(
                        getTooltipItems:
                            (touchedSpots) {
                          return touchedSpots
                              .map(
                                (spot) {
                              return LineTooltipItem(
                                '${spot.y.toStringAsFixed(1)} kg CO₂',

                                const TextStyle(
                                  color:
                                  Colors.white,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              );
                            },
                          ).toList();
                        },
                      ),
                    ),

                    lineBarsData: [
                      LineChartBarData(
                        spots: trendData,

                        isCurved: true,

                        color:
                        Colors.greenAccent,

                        barWidth: 4,

                        isStrokeCapRound:
                        true,

                        dotData:
                        FlDotData(
                          show: true,
                        ),

                        belowBarData:
                        BarAreaData(
                          show: true,

                          color:
                          Colors.greenAccent
                              .withOpacity(
                            0.12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 35),

            /// INSIGHT CARD
            _glassCard(
              child: Row(
                children: [
                  const Icon(
                    Icons.lightbulb,
                    color:
                    Colors.yellowAccent,
                    size: 35,
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Text(
                      '$highestCategory is currently your highest emission source. Try reducing its usage to lower your carbon footprint.',

                      style:
                      const TextStyle(
                        color:
                        Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),




            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    bool fullWidth = false,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color:
        Colors.white.withOpacity(
          0.08,
        ),

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color:
          Colors.white12,
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Icon(
            icon,
            color: color,
            size: 26,
          ),

          const SizedBox(height: 10),

          Text(
            title,

            style: const TextStyle(
              color: Colors.white60,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _legend(
      Color color,
      String label,
      ) {
    return Row(
      mainAxisSize:
      MainAxisSize.min,

      children: [
        Container(
          width: 10,
          height: 10,

          decoration:
          BoxDecoration(
            color: color,
            shape:
            BoxShape.circle,
          ),
        ),

        const SizedBox(width: 6),

        Text(
          label,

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
      BorderRadius.circular(22),

      child: BackdropFilter(
        filter:
        ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),

        child: Container(
          padding:
          const EdgeInsets.all(18),

          decoration:
          BoxDecoration(
            color:
            Colors.white.withOpacity(
              0.08,
            ),

            borderRadius:
            BorderRadius.circular(
              22,
            ),

            border:
            Border.all(
              color:
              Colors.white12,
            ),
          ),

          child: child,
        ),
      ),
    );
  }
}