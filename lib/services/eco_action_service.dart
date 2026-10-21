import 'package:shared_preferences/shared_preferences.dart';

class EcoActionService {
  static const String _ecoActionsKey = 'eco_actions';

  /// Get total completed eco actions
  static Future<int> getEcoActions() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt(_ecoActionsKey) ?? 0;
  }

  /// Complete one eco action
  static Future<int> completeAction() async {
    final prefs = await SharedPreferences.getInstance();

    final currentActions =
        prefs.getInt(_ecoActionsKey) ?? 0;

    final newActions = currentActions + 1;

    await prefs.setInt(
      _ecoActionsKey,
      newActions,
    );

    return newActions;
  }

  /// Reset eco actions
  static Future<void> resetEcoActions() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_ecoActionsKey);
  }
}