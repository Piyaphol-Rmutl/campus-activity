/// อ่านไฟล์ข้อมูลจากดิสก์ (ใช้ dart:io จึงแยกจากไลบรารีหลัก)
library;

import 'dart:io';

import 'activity_core.dart';

/// อ่านกิจกรรมจากไฟล์ JSON แบบ asynchronous
Future<List<Activity>> loadActivities(String path) async {
  final text = await File(path).readAsString();
  return parseActivities(text);
}

/// อ่านรายชื่อนักศึกษาจากไฟล์ CSV
Future<List<Student>> loadStudents(String path) async {
  final text = await File(path).readAsString();
  return parseStudents(text);
}

/// อ่านการลงทะเบียนจากไฟล์ JSON
Future<List<Registration>> loadRegistrations(String path) async {
  final text = await File(path).readAsString();
  return parseRegistrations(text);
}
