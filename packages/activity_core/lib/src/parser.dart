import 'dart:convert';

import 'activity.dart';
import 'registration.dart';
import 'student.dart';

// TODO(w02): แปลงข้อความ JSON (อาร์เรย์) เป็นรายการกิจกรรม
List<Activity> parseActivities(String jsonText) =>
    throw UnimplementedError('TODO(w02)');

/// แปลง CSV ที่มีบรรทัดหัวตาราง ข้ามบรรทัดว่าง
List<Student> parseStudents(String csvText) => csvText
    .split('\n')
    .skip(1)
    .where((line) => line.trim().isNotEmpty)
    .map(Student.fromCsv)
    .toList();

List<Registration> parseRegistrations(String jsonText) {
  final list = jsonDecode(jsonText) as List<dynamic>;
  return [
    for (final item in list)
      Registration.fromJson(item as Map<String, dynamic>),
  ];
}
