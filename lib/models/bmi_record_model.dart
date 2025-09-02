// import 'package:cloud_firestore/cloud_firestore.dart';

class BMIRecord {
  final String id;
  final String userId;
  final double bmi;
  final DateTime timestamp;

  BMIRecord({
    required this.id,
    required this.userId,
    required this.bmi,
    required this.timestamp,
  });

  factory BMIRecord.fromJson(Map<String, dynamic> json, String id) {
    return BMIRecord(
      id: id,
      userId: json['userId'],
      bmi: (json['bmi'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp']), // Updated for now
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'bmi': bmi,
    'timestamp': timestamp,
  };
}
