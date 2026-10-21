import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'carbon_input_screen.dart';
import 'history_screen.dart';
import 'goal_screen.dart';

import '../services/auth_service.dart';
import '../services/storage_service.dart';
import '../services/goal_service.dart';
import '../models/emission_record.dart';

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = "User";

  double goal = 100.0;
  double latestEmission = 0.0;

  bool isLoadingProgress = true;

  /// DAILY ECO TIPS
  final List<Map<String, dynamic>> ecoTips = [
    {
      "icon": Icons.lightbulb_outline,
      "title": "Save Energy",
      "tip": "Turn off unused lights and appliances to save energy.",
      "color": Colors.orange,
    },
    {
      "icon": Icons.water_drop_outlined,
      "title": "Save Water",
      "tip": "Turn off the tap while brushing your teeth.",
      "color": Colors.blue,
    },
    {
      "icon": Icons.directions_walk_outlined,
      "title": "Walk More",
      "tip": "Choose walking or cycling for short distances.",
      "color": Colors.green,
    },
    {
      "icon": Icons.recycling_outlined,
      "title": "Recycle",
      "tip": "Separate recyclable waste from regular waste.",
      "color": Colors.teal,
    },
    {
      "icon": Icons.shopping_bag_outlined,
      "title": "Use Reusable Bags",
      "tip": "Carry reusable bags when going shopping.",
      "color": Colors.purple,
    },
    {
      "icon": Icons.eco_outlined,
      "title": "Go Green",
      "tip":
      "Planting and protecting trees helps reduce carbon emissions.",
      "color": Colors.green,
    },
  ];

  @override
  void initState() {
    super.initState();

    loadUserName();
    loadGoalProgress();
  }

  /// LOAD USER NAME
  Future<void> loadUserName() async {
    final name = await AuthService.getName();

    if (!mounted) return;

    setState(() {
      userName = name ?? "User";
    });
  }

  /// LOAD GOAL AND LATEST EMISSION
  Future<void> loadGoalProgress() async {
    try {
      final records = await StorageService.getRecords();

      final savedGoal = await GoalService.getGoal();

      if (!mounted) return;

      setState(() {
        goal = savedGoal;

        latestEmission =
        records.isNotEmpty
            ? records.first.emission
            : 0.0;

        isLoadingProgress = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoadingProgress = false;
      });
    }
  }

  /// REFRESH HOME SCREEN
  Future<void> refreshHome() async {
    await loadUserName();
    await loadGoalProgress();
  }

  /// CALCULATE GOAL PROGRESS
  double get goalProgress {
    if (goal <= 0 || latestEmission <= 0) {
      return 0.0;
    }

    final progress = latestEmission / goal;

    return progress.clamp(0.0, 1.0);
  }

  /// CHECK IF USER IS WITHIN GOAL
  bool get isWithinGoal {
    if (latestEmission <= 0) {
      return false;
    }

    return latestEmission <= goal;
  }

  /// GET TODAY'S ECO TIP
  Map<String, dynamic> getTodayTip() {
    final now = DateTime.now();

    final dayNumber =
        DateTime(now.year, now.month, now.day)
            .difference(
          DateTime(now.year, 1, 1),
        )
            .inDays;

    return ecoTips[dayNumber % ecoTips.length];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;

    final backgroundColor =
    isDark
        ? const Color(0xFF0F2027)
        : const Color(0xFFF4F7F5);

    final cardColor =
    isDark
        ? const Color(0xFF1B3038)
        : Colors.white;

    final primaryText =
    isDark
        ? Colors.white
        : Colors.black87;

    final secondaryText =
    isDark
        ? Colors.white70
        : Colors.black54;

    final todayTip = getTodayTip();

    return Scaffold(
      backgroundColor: backgroundColor,

      /// SIDEBAR
      drawer: _buildDrawer(
        context,
        isDark,
        primaryText,
        secondaryText,
      ),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        titleSpacing: 8,

        automaticallyImplyLeading: true,

        iconTheme: IconThemeData(
          color: primaryText,
        ),

        title: Row(
          children: [
            /// APP LOGO
            Image.asset(
              'assets/logo/Hlogo.png',
              height: 42,
              fit: BoxFit.contain,
            )
                .animate(
              onPlay: (controller) =>
                  controller.repeat(reverse: true),
            )
                .fade(
              begin: 0.7,
              end: 1,
              duration: 1500.ms,
            ),

            const SizedBox(width: 8),

            /// APP NAME
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: "Eco",
                    style: TextStyle(
                      color: Color(0xFF45A049),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: "Track",
                    style: TextStyle(
                      color: Color(0xFF1AA6A6),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )
                .animate(
              onPlay: (controller) =>
                  controller.repeat(reverse: true),
            )
                .shimmer(
              duration: 2500.ms,
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ],
        ),
      ),

      body: RefreshIndicator(
        onRefresh: refreshHome,

        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),

          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 5),

              /// WELCOME SECTION
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Welcome Back 👋",
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 17,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          userName,
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// MONTHLY GOAL CARD
                  Container(
                    width: 85,
                    height: 85,

                    decoration: BoxDecoration(
                      color: cardColor,

                      borderRadius:
                      BorderRadius.circular(22),

                      border: Border.all(
                        color: isWithinGoal
                            ? Colors.green.withValues(
                          alpha: 0.35,
                        )
                            : Colors.orange.withValues(
                          alpha: 0.35,
                        ),
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: 0.08,
                          ),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: isLoadingProgress
                        ? const Center(
                      child:
                      CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                        : Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,

                      children: [
                        Icon(
                          isWithinGoal
                              ? Icons.check_circle_outline
                              : Icons.flag_outlined,

                          color: isWithinGoal
                              ? Colors.green
                              : Colors.orange,

                          size: 26,
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "${(goalProgress * 100).toInt()}%",

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 18,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        Text(
                          "GOAL",

                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 9,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              /// MAIN CARBON CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(22),

                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF11998E),
                      Color(0xFF38EF7D),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withValues(
                        alpha: 0.25,
                      ),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Track Your Carbon Footprint",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      "Small changes today can create a greener tomorrow.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 15),

                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                            const CarbonInputScreen(),
                          ),
                        ).then((_) {
                          refreshHome();
                        });
                      },

                      icon:
                      const Icon(Icons.calculate),

                      label:
                      const Text("Calculate"),

                      style:
                      ElevatedButton.styleFrom(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fade(duration: 600.ms)
                  .scale(),

              const SizedBox(height: 28),

              /// EXPLORE
              Text(
                "Explore EcoTrack",
                style: TextStyle(
                  color: primaryText,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              GridView.count(
                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,

                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                childAspectRatio: 1.35,

                children: [
                  _buildFeatureCard(
                    context: context,
                    icon: Icons.history,
                    title: "History",
                    subtitle: "Previous records",
                    cardColor: cardColor,
                    textColor: primaryText,
                    iconColor: Colors.orange,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const HistoryScreen(),
                        ),
                      );
                    },
                  ),

                  _buildFeatureCard(
                    context: context,
                    icon: Icons.flag_outlined,
                    title: "Goals",
                    subtitle: "Your targets",
                    cardColor: cardColor,
                    textColor: primaryText,
                    iconColor: Colors.green,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const GoalScreen(),
                        ),
                      ).then((_) {
                        refreshHome();
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 28),

              /// DAILY ECO TIP
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius:
                  BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: 0.05,
                      ),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      width: 55,
                      height: 55,

                      decoration: BoxDecoration(
                        color:
                        (todayTip["color"] as Color)
                            .withValues(alpha: 0.15),

                        shape: BoxShape.circle,
                      ),

                      child: Icon(
                        todayTip["icon"] as IconData,

                        color:
                        todayTip["color"] as Color,

                        size: 28,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Daily Eco Tip",
                            style: TextStyle(
                              color: primaryText,
                              fontWeight:
                              FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            todayTip["title"] as String,
                            style: TextStyle(
                              color:
                              todayTip["color"]
                              as Color,
                              fontWeight:
                              FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            todayTip["tip"] as String,
                            style: TextStyle(
                              color: secondaryText,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fade(duration: 600.ms)
                  .slideY(begin: 0.15),

              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }

  /// FEATURE CARD
  Widget _buildFeatureCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color cardColor,
    required Color textColor,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: cardColor,
          borderRadius:
          BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: 0.06,
              ),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [
            Icon(
              icon,
              color: iconColor,
              size: 30,
            ),

            const SizedBox(height: 10),

            Text(
              title,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              subtitle,
              style: TextStyle(
                color:
                textColor.withValues(alpha: 0.55),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// DRAWER / SIDEBAR
  Drawer _buildDrawer(
      BuildContext context,
      bool isDark,
      Color primaryText,
      Color secondaryText,
      ) {
    return Drawer(
      backgroundColor:
      isDark
          ? const Color(0xFF132A32)
          : Colors.white,

      child: ListView(
        padding: EdgeInsets.zero,

        children: [
          /// HEADER
          Container(
            height: 190,

            padding: const EdgeInsets.fromLTRB(
              24,
              35,
              20,
              20,
            ),

            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF11998E),
                  Color(0xFF38EF7D),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),

            child: Row(
              children: [
                Image.asset(
                  'assets/logo/Hlogo.png',
                  width: 70,
                  height: 70,
                  fit: BoxFit.contain,
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [
                      const Text(
                        "EcoTrack",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Sustainable Living Companion",
                        style: TextStyle(
                          color: Colors.white
                              .withValues(alpha: 0.85),
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          _drawerTile(
            context: context,
            icon: Icons.calculate_outlined,
            title: "Carbon Calculator",
            color: Colors.greenAccent,
            primaryText: primaryText,
            secondaryText: secondaryText,
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const CarbonInputScreen(),
                ),
              ).then((_) {
                refreshHome();
              });
            },
          ),

          _drawerTile(
            context: context,
            icon: Icons.history,
            title: "Calculation History",
            color: Colors.blueAccent,
            primaryText: primaryText,
            secondaryText: secondaryText,
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const HistoryScreen(),
                ),
              );
            },
          ),

          _drawerTile(
            context: context,
            icon: Icons.flag_outlined,
            title: "Carbon Goal",
            color: Colors.orangeAccent,
            primaryText: primaryText,
            secondaryText: secondaryText,
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const GoalScreen(),
                ),
              ).then((_) {
                refreshHome();
              });
            },
          ),

          _drawerTile(
            context: context,
            icon:
            Icons.tips_and_updates_outlined,
            title: "Eco Tips",
            color: Colors.lightGreenAccent,
            primaryText: primaryText,
            secondaryText: secondaryText,
            onTap: () {
              Navigator.pop(context);

              _showComingSoon(
                context,
                "Eco Tips",
              );
            },
          ),

          const Divider(),

          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),

            child: Text(
              "Future Upgrades",
              style: TextStyle(
                color: secondaryText,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),

          _drawerTile(
            context: context,
            icon: Icons.smart_toy_outlined,
            title: "AI Eco Assistant",
            subtitle: "Coming soon",
            locked: true,
            color: Colors.green,
            primaryText: primaryText,
            secondaryText: secondaryText,
            onTap: () {
              _showComingSoon(
                context,
                "AI Eco Assistant",
              );
            },
          ),

          _drawerTile(
            context: context,
            icon: Icons.groups_outlined,
            title: "Community Challenges",
            subtitle: "Coming soon",
            locked: true,
            color: Colors.blue,
            primaryText: primaryText,
            secondaryText: secondaryText,
            onTap: () {
              _showComingSoon(
                context,
                "Community Challenges",
              );
            },
          ),

          _drawerTile(
            context: context,
            icon:
            Icons.emoji_events_outlined,
            title: "Rewards System",
            subtitle: "Coming soon",
            locked: true,
            color: Colors.orange,
            primaryText: primaryText,
            secondaryText: secondaryText,
            onTap: () {
              _showComingSoon(
                context,
                "Rewards System",
              );
            },
          ),

          const Divider(),

          _drawerTile(
            context: context,
            icon: Icons.info_outline,
            title: "About EcoTrack",
            color: primaryText,
            primaryText: primaryText,
            secondaryText: secondaryText,
            onTap: () {
              _showAbout(context);
            },
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  /// DRAWER TILE
  Widget _drawerTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    String? subtitle,
    required Color color,
    required Color primaryText,
    required Color secondaryText,
    required VoidCallback onTap,
    bool locked = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: color,
      ),

      title: Text(
        title,
        style: TextStyle(
          color: primaryText,
          fontWeight: FontWeight.w600,
        ),
      ),

      subtitle: subtitle != null
          ? Text(
        subtitle,
        style: TextStyle(
          color: secondaryText,
          fontSize: 12,
        ),
      )
          : null,

      trailing: locked
          ? Icon(
        Icons.lock_outline,
        color: secondaryText,
        size: 18,
      )
          : Icon(
        Icons.arrow_forward_ios,
        size: 15,
        color: secondaryText,
      ),

      onTap: onTap,
    );
  }

  /// COMING SOON MESSAGE
  void _showComingSoon(
      BuildContext context,
      String feature,
      ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "$feature is coming soon!",
        ),
      ),
    );
  }

  /// ABOUT DIALOG
  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,

      applicationName: "EcoTrack",

      applicationVersion: "1.0.0",

      applicationIcon: Image.asset(
        'assets/logo/Hlogo.png',
        width: 40,
        height: 40,
      ),

      children: const [
        Text(
          "EcoTrack helps you calculate and track your carbon footprint and build sustainable habits.",
        ),
      ],
    );
  }
}