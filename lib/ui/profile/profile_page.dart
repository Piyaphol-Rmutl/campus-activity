// TODO(w03): ลบบรรทัด ignore นี้เมื่อใช้วิดเจ็ตย่อยครบ
// ignore_for_file: unused_import
import 'package:activity_core/activity_core.dart';
import 'package:flutter/material.dart';

import 'widgets/hours_card.dart';
import 'widgets/info_row.dart';
import 'widgets/profile_header.dart';

/// หน้าโปรไฟล์นักศึกษา: ส่วนหัว ชั่วโมงกิจกรรม และข้อมูลทั่วไป
class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.student,
    required this.summary,
  });

  final Student student;
  final HoursSummary summary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('โปรไฟล์นักศึกษา')),
      // TODO(w03): ใช้ ListView (padding 24) เรียง ProfileHeader,
      // HoursCard และ InfoRow 3 แถว (สาขา ชั้นปี อีเมล)
      body: const Center(child: Text('TODO: หน้าโปรไฟล์')),
    );
  }
}
