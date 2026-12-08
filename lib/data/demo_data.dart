import 'package:activity_core/activity_core.dart';
import 'package:flutter/services.dart';

/// ข้อมูลตัวอย่างจากไฟล์แอสเซต (ใช้จนกว่าจะต่อเซิร์ฟเวอร์ในใบงานที่ 10)
class DemoData {
  const DemoData({
    required this.activities,
    required this.students,
    required this.registrations,
  });

  /// สร้างจากข้อความของไฟล์ทั้งสาม (ใช้ในเทสต์ได้)
  factory DemoData.fromStrings({
    required String activitiesJson,
    required String studentsCsv,
    required String registrationsJson,
  }) => DemoData(
    activities: parseActivities(activitiesJson),
    students: parseStudents(studentsCsv),
    registrations: parseRegistrations(registrationsJson),
  );

  final List<Activity> activities;
  final List<Student> students;
  final List<Registration> registrations;

  /// นักศึกษาที่ใช้แอป (คนแรกในไฟล์)
  Student get student => students.first;

  /// การลงทะเบียนของนักศึกษาที่ใช้แอป
  List<Registration> get myRegistrations =>
      registrations.where((r) => r.studentId == student.id).toList();

  /// อ่านไฟล์ใน assets/data/ พร้อมกันแบบ Future
  static Future<DemoData> load(AssetBundle bundle) async {
    final (activities, students, registrations) = await (
      bundle.loadString('assets/data/activities.json'),
      bundle.loadString('assets/data/students.csv'),
      bundle.loadString('assets/data/registrations.json'),
    ).wait;
    return DemoData.fromStrings(
      activitiesJson: activities,
      studentsCsv: students,
      registrationsJson: registrations,
    );
  }
}
