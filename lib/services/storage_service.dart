import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/emission_record.dart';


class StorageService {
  static const String key = "emission_records";

  // SAVE RECORD
  static Future<void> saveRecord(
      EmissionRecord record,
      ) async {
    final prefs =
    await SharedPreferences.getInstance();

    List<String> existing =
        prefs.getStringList(key) ?? [];

    existing.add(
      jsonEncode(record.toMap()),
    );

    await prefs.setStringList(
      key,
      existing,
    );

  }

  // GET RECORDS
  static Future<List<EmissionRecord>> getRecords() async {
    final prefs =
    await SharedPreferences.getInstance();

    List<String> data =
        prefs.getStringList(key) ?? [];

    return data
        .map(
          (e) => EmissionRecord.fromMap(
        jsonDecode(e),
      ),
    )
        .toList()
        .reversed
        .toList();
  }

  // CLEAR ALL HISTORY
  static Future<void> clearHistory() async {
    final prefs =
    await SharedPreferences.getInstance();

    await prefs.remove(key);
  }

  // DELETE SINGLE RECORD
  static Future<void> deleteRecord(
      int index,
      ) async {
    final prefs =
    await SharedPreferences.getInstance();

    List<String> data =
        prefs.getStringList(key) ?? [];

    if (index >= 0 && index < data.length) {
      data.removeAt(
        data.length - 1 - index,
      );

      await prefs.setStringList(
        key,
        data,
      );
    }
  }
}