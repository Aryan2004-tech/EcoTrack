import 'package:flutter/material.dart';

import '../services/eco_action_service.dart';

class EcoActionsScreen extends StatefulWidget {
  const EcoActionsScreen({super.key});

  @override
  State<EcoActionsScreen> createState() =>
      _EcoActionsScreenState();
}

class _EcoActionsScreenState
    extends State<EcoActionsScreen> {
  int totalActions = 0;

  final List<Map<String, dynamic>> ecoActions = [
    {
      'title': 'Save Electricity',
      'subtitle': 'Turn off unused lights and appliances',
      'icon': Icons.lightbulb_outline,
      'color': Colors.yellowAccent,
    },
    {
      'title': 'Walk or Cycle',
      'subtitle': 'Choose walking or cycling for short trips',
      'icon': Icons.directions_walk,
      'color': Colors.greenAccent,
    },
    {
      'title': 'Use Public Transport',
      'subtitle': 'Reduce emissions by sharing transportation',
      'icon': Icons.directions_bus,
      'color': Colors.blueAccent,
    },
    {
      'title': 'Save Water',
      'subtitle': 'Avoid wasting water during daily activities',
      'icon': Icons.water_drop_outlined,
      'color': Colors.lightBlueAccent,
    },
    {
      'title': 'Reduce Plastic',
      'subtitle': 'Avoid single-use plastic products',
      'icon': Icons.recycling,
      'color': Colors.orangeAccent,
    },
    {
      'title': 'Plant Care',
      'subtitle': 'Take care of plants and support greenery',
      'icon': Icons.eco_outlined,
      'color': Colors.lightGreenAccent,
    },
  ];

  @override
  void initState() {
    super.initState();
    loadActions();
  }

  Future<void> loadActions() async {
    final actions =
    await EcoActionService.getEcoActions();

    if (!mounted) return;

    setState(() {
      totalActions = actions;
    });
  }

  Future<void> completeAction(
      String actionName,
      ) async {
    final actions =
    await EcoActionService.completeAction();

    if (!mounted) return;

    setState(() {
      totalActions = actions;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$actionName completed! 🌱',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          'Eco Actions',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: RefreshIndicator(
        onRefresh: loadActions,

        child: ListView(
          physics:
          const AlwaysScrollableScrollPhysics(),

          padding: const EdgeInsets.all(20),

          children: [
            /// TOTAL ACTION CARD
            Container(
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF11998E),
                    Color(0xFF38EF7D),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

                borderRadius:
                BorderRadius.circular(25),
              ),

              child: Column(
                children: [
                  const Icon(
                    Icons.eco,
                    color: Colors.white,
                    size: 55,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '$totalActions',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Text(
                    'Eco Actions Completed',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Choose an action',
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            /// ACTION LIST
            ...ecoActions.map(
                  (action) => _buildActionCard(
                title: action['title'],
                subtitle: action['subtitle'],
                icon: action['icon'],
                color: action['color'],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 14,
      ),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFF1B3038),

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: Colors.white.withValues(
            alpha: 0.08,
          ),
        ),
      ),

      child: Row(
        children: [
          /// ICON
          Container(
            width: 52,
            height: 52,

            decoration: BoxDecoration(
              color: color.withValues(
                alpha: 0.15,
              ),

              borderRadius:
              BorderRadius.circular(15),
            ),

            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),

          const SizedBox(width: 15),

          /// TEXT
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,

                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          /// COMPLETE BUTTON
          IconButton(
            onPressed: () =>
                completeAction(title),

            icon: const Icon(
              Icons.check_circle_outline,
              color: Colors.greenAccent,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}