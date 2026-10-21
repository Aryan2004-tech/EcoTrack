import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/achievement_service.dart';
import '../services/streak_service.dart';
import '../models/emission_record.dart';
import '../services/storage_service.dart';
import '../services/goal_service.dart';

class JourneyScreen extends StatefulWidget {
  const JourneyScreen({super.key});

  @override
  State<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends State<JourneyScreen> {
  int currentStreak = 0;
  int longestStreak = 0;
  int totalCalculations = 0;

  List<EmissionRecord> records = [];

  double goal = 100.0;
  double latestEmission = 0.0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadJourneyData();
  }

  Future<void> loadJourneyData() async {
    try {
      final records = await StorageService.getRecords();

      final streak =
      await StreakService.getCurrentStreak();

      final longest =
      await StreakService.getLongestStreak();

      final savedGoal =
      await GoalService.getGoal();

      if (!mounted) return;

      setState(() {
        this.records = records;

        currentStreak = streak;
        longestStreak = longest;

        totalCalculations = records.length;

        goal = savedGoal;

        latestEmission =
        records.isNotEmpty
            ? records.first.emission
            : 0.0;

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  int get completedGoals {
    if (latestEmission <= 0) return 0;

    return latestEmission <= goal ? 1 : 0;
  }

  int get ecoActions {
    int actions = 0;

    if (totalCalculations >= 1) {
      actions++;
    }

    if (currentStreak >= 3) {
      actions++;
    }

    if (latestEmission > 0 &&
        latestEmission <= goal) {
      actions++;
    }

    return actions;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFF0F2027),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Your Eco Journey",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            onPressed: loadJourneyData,
            icon: const Icon(
              Icons.refresh,
              color: Colors.white,
            ),
          ),
        ],
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(
          color: Colors.greenAccent,
        ),
      )
          : RefreshIndicator(
        onRefresh: loadJourneyData,

        child: SingleChildScrollView(
          physics:
          const AlwaysScrollableScrollPhysics(),

          padding:
          const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              /// ================= STREAK CARD =================

              Container(
                width: double.infinity,

                padding:
                const EdgeInsets.all(22),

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

                  boxShadow: [
                    BoxShadow(
                      color: Colors.green
                          .withValues(alpha: 0.25),

                      blurRadius: 15,

                      offset:
                      const Offset(0, 8),
                    ),
                  ],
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
                      "$currentStreak "
                          "${currentStreak == 1 ? 'Day' : 'Days'} Streak",

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      currentStreak == 0
                          ? "Start your sustainable journey today!"
                          : "Keep going! You're building a greener habit.",

                      textAlign: TextAlign.center,

                      style: const TextStyle(
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white
                            .withValues(alpha: 0.15),

                        borderRadius:
                        BorderRadius.circular(20),
                      ),

                      child: Text(
                        "Longest streak: $longestStreak days",

                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fade(duration: 500.ms)
                  .slideY(
                begin: 0.1,
                end: 0,
              ),

              const SizedBox(height: 30),

              /// ================= PROGRESS =================

              const Text(
                "Your Progress",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _progressCard(
                icon:
                Icons.calculate_outlined,

                title:
                "Carbon Calculations",

                value:
                totalCalculations.toString(),

                color:
                Colors.greenAccent,
              ),

              _progressCard(
                icon:
                Icons.flag_outlined,

                title:
                "Goals Completed",

                value:
                completedGoals.toString(),

                color:
                Colors.blueAccent,
              ),

              _progressCard(
                icon:
                Icons.eco_outlined,

                title:
                "Eco Actions",

                value:
                ecoActions.toString(),

                color:
                Colors.lightGreenAccent,
              ),

              const SizedBox(height: 30),

              /// ================= ACHIEVEMENTS =================

              const Text(
                "Achievements",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _achievementCard(
                icon: Icons.looks_one,
                title: "First Step",
                subtitle: "Complete your first calculation",
                unlocked: AchievementService.hasFirstStep(records),
                current: totalCalculations > 0 ? 1 : 0,
                target: 1,
                unit: "calculation",
              ),

              _achievementCard(
                icon: Icons.local_fire_department,
                title: "Eco Streak",
                subtitle: "Stay active for 7 consecutive days",
                unlocked: AchievementService.hasEcoStreak(longestStreak),
                current: longestStreak,
                target: 7,
                unit: "days",
              ),

              _achievementCard(
                icon: Icons.emoji_events_outlined,
                title: "Green Champion",
                subtitle: "Complete 10 carbon calculations",
                unlocked: AchievementService.hasGreenChampion(records),
                current: totalCalculations,
                target: 10,
                unit: "calculations",
              ),

              _achievementCard(
                icon: Icons.workspace_premium_outlined,
                title: "Eco Master",
                subtitle: "Complete 50 carbon calculations",
                unlocked: AchievementService.hasEcoMaster(records),
                current: totalCalculations,
                target: 50,
                unit: "calculations",
              ),

              _achievementCard(
                icon: Icons.flag_outlined,
                title: "Goal Keeper",
                subtitle: "Stay within your carbon goal",
                unlocked: AchievementService.hasGoalKeeper(
                  records,
                  goal,
                ),
                current: latestEmission <= goal && latestEmission > 0 ? 1 : 0,
                target: 1,
                unit: "goal",
              ),

              _achievementCard(
                icon: Icons.bolt_outlined,
                title: "Consistent User",
                subtitle: "Reach a 30-day streak",
                unlocked: AchievementService.hasConsistentUser(
                  longestStreak,
                ),
                current: longestStreak,
                target: 30,
                unit: "days",
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= PROGRESS CARD =================

  Widget _progressCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      margin:
      const EdgeInsets.only(bottom: 12),

      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color:
        const Color(0xFF1B3038),

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color:
          Colors.white.withValues(
            alpha: 0.08,
          ),
        ),
      ),

      child: Row(
        children: [
          Container(
            padding:
            const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color:
              color.withValues(
                alpha: 0.15,
              ),

              borderRadius:
              BorderRadius.circular(14),
            ),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              title,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),

          Text(
            value,

            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    ).animate().fade(duration: 400.ms);
  }

  /// ================= ACHIEVEMENT CARD =================

  Widget _achievementCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool unlocked,
    required int current,
    required int target,
    required String unit,
  }) {
    final progress = (current / target).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF1B3038),
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: unlocked
              ? Colors.greenAccent.withValues(alpha: 0.35)
              : Colors.white.withValues(alpha: 0.06),
        ),
      ),

      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,

                decoration: BoxDecoration(
                  color: unlocked
                      ? Colors.greenAccent.withValues(alpha: 0.15)
                      : Colors.white.withValues(alpha: 0.08),

                  borderRadius: BorderRadius.circular(14),
                ),

                child: Icon(
                  icon,
                  color: unlocked
                      ? Colors.greenAccent
                      : Colors.orangeAccent,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: unlocked
                            ? Colors.white
                            : Colors.white70,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Icon(
                unlocked
                    ? Icons.check_circle
                    : Icons.lock_outline,

                color: unlocked
                    ? Colors.greenAccent
                    : Colors.white38,
              ),
            ],
          ),

          const SizedBox(height: 15),

          /// ACHIEVEMENT PROGRESS BAR
          LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: Colors.white12,

            valueColor: AlwaysStoppedAnimation<Color>(
              unlocked
                  ? Colors.greenAccent
                  : Colors.orangeAccent,
            ),

            borderRadius: BorderRadius.circular(10),
          ),

          const SizedBox(height: 8),

          Align(
            alignment: Alignment.centerRight,

            child: Text(
              "$current / $target $unit",

              style: const TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fade(duration: 500.ms)
        .slideX(
      begin: 0.05,
      end: 0,
    );
  }
}