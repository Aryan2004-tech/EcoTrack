import '../models/carbon_record.dart';

class DataService {
  static List<CarbonRecord> records = [];

  static void addRecord(CarbonRecord record) {
    records.add(record);
  }
}