import '../models/emission_record.dart';

class AchievementService {
  /// FIRST STEP
  static bool hasFirstStep(List<EmissionRecord> records) {
    return records.isNotEmpty;
  }

  /// GREEN CHAMPION
  static bool hasGreenChampion(List<EmissionRecord> records) {
    return records.length >= 10;
  }

  /// ECO MASTER
  static bool hasEcoMaster(List<EmissionRecord> records) {
    return records.length >= 50;
  }

  /// ECO STREAK
  static bool hasEcoStreak(int longestStreak) {
    return longestStreak >= 7;
  }

  /// CONSISTENT USER
  static bool hasConsistentUser(int longestStreak) {
    return longestStreak >= 30;
  }

  /// GOAL KEEPER
  static bool hasGoalKeeper(
      List<EmissionRecord> records,
      double goal,
      ) {
    if (records.isEmpty) return false;

    // Unlock when the latest calculation is within the goal
    return records.first.emission <= goal;
  }
}