import 'package:shared_preferences/shared_preferences.dart';

class GoalService {
  static const String goalKey = "carbon_goal";

  static Future<void> saveGoal(double goal) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setDouble(goalKey, goal);
  }

  static Future<double> getGoal() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getDouble(goalKey) ?? 100.0;
  }
}