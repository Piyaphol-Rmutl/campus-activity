import 'dart:io';

import 'package:campus_activity/app.dart';
import 'package:campus_activity/data/demo_data.dart';
import 'package:flutter_test/flutter_test.dart';

/// อ่านข้อมูลตัวอย่างจาก assets/data/ โดยตรง (ไม่ผ่าน rootBundle)
DemoData loadTestData() => DemoData.fromStrings(
  activitiesJson: File('assets/data/activities.json')
      .readAsStringSync(),
  studentsCsv: File('assets/data/students.csv').readAsStringSync(),
  registrationsJson: File('assets/data/registrations.json')
      .readAsStringSync(),
);

/// สร้างแอปทั้งแอปด้วยข้อมูลตัวอย่าง
Future<DemoData> pumpApp(WidgetTester tester) async {
  final data = loadTestData();
  await tester.pumpWidget(CampusActivityApp(data: data));
  await tester.pumpAndSettle();
  return data;
}
