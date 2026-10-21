class EmissionRecord {

  final double emission;
  final String date;
  final int timestamp;

  EmissionRecord({
    required this.emission,
    required this.date,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'emission': emission,
      'date': date,
      'timestamp': timestamp,
    };
  }

  factory EmissionRecord.fromMap(Map<String, dynamic> map) {
    return EmissionRecord(
      emission: map['emission'],
      date: map['date'],
      timestamp: map['timestamp'],
    );
  }

}