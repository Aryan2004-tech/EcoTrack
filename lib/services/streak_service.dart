import '../models/emission_record.dart';
import 'storage_service.dart';

class StreakService {
  /// Current consecutive monthly calculation streak
  static Future<int> getCurrentStreak() async {
    final records = await StorageService.getRecords();

    if (records.isEmpty) {
      return 0;
    }

    final months = _getUniqueMonths(records);

    if (months.isEmpty) {
      return 0;
    }

    final now = DateTime.now();

    final currentMonth = DateTime(
      now.year,
      now.month,
    );

    final previousMonth = DateTime(
      now.year,
      now.month - 1,
    );

    int streak = 0;
    DateTime checkMonth;

    /// If user has calculated this month,
    /// start checking from current month.
    if (months.contains(_monthKey(currentMonth))) {
      checkMonth = currentMonth;
    }

    /// Otherwise start from previous month.
    else if (months.contains(_monthKey(previousMonth))) {
      checkMonth = previousMonth;
    }

    /// No recent activity.
    else {
      return 0;
    }

    while (months.contains(_monthKey(checkMonth))) {
      streak++;

      checkMonth = DateTime(
        checkMonth.year,
        checkMonth.month - 1,
      );
    }

    return streak;
  }

  /// Longest consecutive monthly streak
  static Future<int> getLongestStreak() async {
    final records = await StorageService.getRecords();

    if (records.isEmpty) {
      return 0;
    }

    final months = _getUniqueMonths(records);

    if (months.isEmpty) {
      return 0;
    }

    final sortedMonths = months
        .map(_monthFromKey)
        .toList()
      ..sort();

    int longestStreak = 1;
    int currentStreak = 1;

    for (int i = 1;
    i < sortedMonths.length;
    i++) {
      final previous = sortedMonths[i - 1];

      final current = sortedMonths[i];

      final expectedNextMonth = DateTime(
        previous.year,
        previous.month + 1,
      );

      if (current.year == expectedNextMonth.year &&
          current.month == expectedNextMonth.month) {
        currentStreak++;
      } else {
        currentStreak = 1;
      }

      if (currentStreak > longestStreak) {
        longestStreak = currentStreak;
      }
    }

    return longestStreak;
  }

  /// Kept for compatibility with StorageService.
  ///
  /// The streak is calculated directly from saved records,
  /// so no manual update is required.
  static Future<void> updateStreak() async {
    return;
  }

  /// Create unique year-month values.
  static Set<String> _getUniqueMonths(
      List<EmissionRecord> records,
      ) {
    return records
        .map((record) {
      final date = DateTime.fromMillisecondsSinceEpoch(
        record.timestamp,
      );

      return _monthKey(
        DateTime(
          date.year,
          date.month,
        ),
      );
    })
        .toSet();
  }

  static String _monthKey(DateTime date) {
    return "${date.year}-${date.month}";
  }

  static DateTime _monthFromKey(String key) {
    final parts = key.split("-");

    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }
}