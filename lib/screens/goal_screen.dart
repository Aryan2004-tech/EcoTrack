import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../services/storage_service.dart';
import '../services/goal_service.dart';

class GoalScreen extends StatefulWidget {
  const GoalScreen({super.key});

  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  double goal = 100.0;
  double currentEmission = 0.0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadGoalData();
  }

  /// LOAD GOAL + LATEST EMISSION
  Future<void> loadGoalData() async {
    try {
      final records = await StorageService.getRecords();
      final savedGoal = await GoalService.getGoal();

      if (!mounted) return;

      setState(() {
        goal = savedGoal;

        /// Latest carbon calculation
        currentEmission =
        records.isNotEmpty ? records.first.emission : 0.0;

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  /// REAL PERCENTAGE
  ///
  /// Example:
  /// Goal = 55
  /// Emission = 107.5
  /// Result = 195%
  double get actualPercentage {
    if (goal <= 0) return 0.0;

    return (currentEmission / goal) * 100;
  }

  /// CIRCLE PROGRESS
  ///
  /// CircularProgressIndicator must stay between 0 and 1.
  double get progress {
    if (goal <= 0) return 0.0;

    return (currentEmission / goal).clamp(0.0, 1.0);
  }

  /// REMAINING EMISSION
  double get remainingEmission {
    final remaining = goal - currentEmission;

    return remaining > 0 ? remaining : 0.0;
  }

  /// CHECK IF GOAL IS EXCEEDED
  bool get goalExceeded {
    return currentEmission > goal;
  }

  /// EXCEEDED AMOUNT
  double get exceededAmount {
    if (!goalExceeded) return 0.0;

    return currentEmission - goal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        centerTitle: true,

        title: const Text(
          'Carbon Goals',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: loadGoalData,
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
        onRefresh: loadGoalData,

        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),

          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              _buildProgressCard(),

              const SizedBox(height: 20),

              _buildDetailsCard(),

              const SizedBox(height: 25),

              _buildGoalButton(),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// PROGRESS CARD
  Widget _buildProgressCard() {
    final percentage = actualPercentage.toStringAsFixed(0);

    final progressColor =
    goalExceeded ? Colors.redAccent : Colors.greenAccent;

    return _card(
      child: Column(
        children: [
          const Text(
            'Your Carbon Goal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            height: 200,
            width: 200,

            child: Stack(
              alignment: Alignment.center,

              children: [
                SizedBox(
                  height: 200,
                  width: 200,

                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 15,

                    backgroundColor: Colors.white12,

                    valueColor:
                    AlwaysStoppedAnimation<Color>(
                      progressColor,
                    ),
                  ),
                ),

                Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [
                    Text(
                      '$percentage%',

                      style: TextStyle(
                        color: progressColor,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Goal Used',
                      style: TextStyle(
                        color: Colors.white60,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          Text(
            goalExceeded
                ? 'Your carbon goal has been exceeded!'
                : currentEmission == 0
                ? 'Start tracking your carbon footprint today.'
                : 'You are still within your carbon target.',

            textAlign: TextAlign.center,

            style: TextStyle(
              color: progressColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    ).animate().fade(duration: 500.ms).scale();
  }

  /// DETAILS CARD
  Widget _buildDetailsCard() {
    return _card(
      child: Column(
        children: [
          _detailRow(
            Icons.flag,
            'Target Goal',
            '${goal.toStringAsFixed(1)} kg CO₂',
            Colors.greenAccent,
          ),

          const Divider(color: Colors.white12),

          _detailRow(
            Icons.co2,
            'Latest Emission',
            '${currentEmission.toStringAsFixed(1)} kg CO₂',
            Colors.orangeAccent,
          ),

          const Divider(color: Colors.white12),

          _detailRow(
            goalExceeded
                ? Icons.warning_amber_rounded
                : Icons.eco,

            goalExceeded
                ? 'Exceeded By'
                : 'Remaining',

            goalExceeded
                ? '${exceededAmount.toStringAsFixed(1)} kg CO₂'
                : '${remainingEmission.toStringAsFixed(1)} kg CO₂',

            goalExceeded
                ? Colors.redAccent
                : Colors.lightGreenAccent,
          ),
        ],
      ),
    ).animate().fade(
      delay: 150.ms,
      duration: 500.ms,
    );
  }

  /// DETAIL ROW
  Widget _detailRow(
      IconData icon,
      String title,
      String value,
      Color color,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),

      child: Row(
        children: [
          Icon(
            icon,
            color: color,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 15,
              ),
            ),
          ),

          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  /// SET NEW GOAL BUTTON
  Widget _buildGoalButton() {
    return SizedBox(
      width: double.infinity,

      child: ElevatedButton.icon(
        onPressed: _showGoalDialog,

        icon: const Icon(Icons.edit),

        label: const Text(
          'Set New Goal',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.greenAccent,
          foregroundColor: Colors.black,

          padding:
          const EdgeInsets.symmetric(vertical: 16),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    ).animate().fade(
      delay: 250.ms,
      duration: 500.ms,
    );
  }

  /// GOAL DIALOG
  void _showGoalDialog() {
    final controller = TextEditingController(
      text: goal.toStringAsFixed(1),
    );

    showDialog(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1B3038),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: const Text(
            'Set Carbon Goal',
            style: TextStyle(
              color: Colors.white,
            ),
          ),

          content: TextField(
            controller: controller,

            style: const TextStyle(
              color: Colors.white,
            ),

            keyboardType:
            const TextInputType.numberWithOptions(
              decimal: true,
            ),

            decoration: const InputDecoration(
              labelText: 'Target emission',

              labelStyle: TextStyle(
                color: Colors.white60,
              ),

              suffixText: 'kg CO₂',

              suffixStyle: TextStyle(
                color: Colors.greenAccent,
              ),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: Colors.white70,
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                final value =
                double.tryParse(controller.text.trim());

                if (value == null || value <= 0) {
                  return;
                }

                await GoalService.saveGoal(value);

                if (!mounted) return;

                Navigator.pop(dialogContext);

                await loadGoalData();
              },

              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  /// COMMON CARD DESIGN
  Widget _card({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: Colors.white.withValues(alpha: 0.15),
        ),
      ),

      child: child,
    );
  }
}