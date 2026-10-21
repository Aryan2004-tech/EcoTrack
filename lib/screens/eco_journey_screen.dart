import 'package:flutter/material.dart';

class EcoJourneyScreen extends StatelessWidget {
  const EcoJourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF0F2027);
    const cardColor = Color(0xFF1B3038);

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 0,
        automaticallyImplyLeading: false,

        title: const Row(
          children: [
            Icon(
              Icons.eco,
              color: Colors.greenAccent,
            ),

            SizedBox(width: 8),

            Text(
              "My Eco Journey",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// MAIN ECO LEVEL CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),

                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF11998E),
                    Color(0xFF38EF7D),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),

              child: Column(
                children: [
                  const Icon(
                    Icons.workspace_premium,
                    size: 55,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "Eco Explorer",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Level 3 • Keep making sustainable choices",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),

                    child: const LinearProgressIndicator(
                      value: 0.65,
                      minHeight: 10,
                      backgroundColor: Colors.white24,
                      valueColor:
                      AlwaysStoppedAnimation(Colors.white),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "650 / 1000 XP",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// STATS
            Row(
              children: [
                Expanded(
                  child: _statCard(
                    cardColor: cardColor,
                    icon: Icons.local_fire_department,
                    iconColor: Colors.orangeAccent,
                    value: "12",
                    label: "Day Streak",
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _statCard(
                    cardColor: cardColor,
                    icon: Icons.stars_rounded,
                    iconColor: Colors.yellowAccent,
                    value: "650",
                    label: "Eco Points",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    cardColor: cardColor,
                    icon: Icons.emoji_events,
                    iconColor: Colors.blueAccent,
                    value: "8",
                    label: "Achievements",
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _statCard(
                    cardColor: cardColor,
                    icon: Icons.verified,
                    iconColor: Colors.greenAccent,
                    value: "3",
                    label: "Challenges",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// DAILY CHALLENGE
            const Text(
              "Today's Challenge",
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                children: [
                  Container(
                    width: 55,
                    height: 55,

                    decoration: BoxDecoration(
                      color: Colors.greenAccent.withValues(
                        alpha: 0.12,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: const Icon(
                      Icons.lightbulb_outline,
                      color: Colors.greenAccent,
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 15),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Save Energy Today",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "Switch off unused lights and appliances.",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// ACHIEVEMENTS
            const Text(
              "Recent Achievements",
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _achievementCard(
              cardColor: cardColor,
              icon: Icons.eco,
              iconColor: Colors.greenAccent,
              title: "First Footprint",
              subtitle: "Completed your first carbon calculation",
            ),

            _achievementCard(
              cardColor: cardColor,
              icon: Icons.local_fire_department,
              iconColor: Colors.orangeAccent,
              title: "Eco Streak",
              subtitle: "Used EcoTrack for 7 consecutive days",
            ),

            _achievementCard(
              cardColor: cardColor,
              icon: Icons.energy_savings_leaf,
              iconColor: Colors.green,
              title: "Energy Saver",
              subtitle: "Completed an energy-saving challenge",
            ),

            const SizedBox(height: 20),

            /// FUTURE REWARDS
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(20),

                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.08),
                ),
              ),

              child: const Row(
                children: [
                  Icon(
                    Icons.card_giftcard,
                    color: Colors.white54,
                    size: 35,
                  ),

                  SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Rewards Coming Soon",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "Redeem Eco Points for exciting rewards in future updates.",
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required Color cardColor,
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 12,
      ),

      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 30,
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _achievementCard({
    required Color cardColor,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,

            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),

            child: Icon(
              icon,
              color: iconColor,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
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
        ],
      ),
    );
  }
}