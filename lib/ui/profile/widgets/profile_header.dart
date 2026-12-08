import 'package:flutter/material.dart';

/// ส่วนหัวของโปรไฟล์: รูปจากแอสเซต ชื่อ และรหัสนักศึกษา
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.studentId,
    required this.imagePath,
  });

  final String name;
  final String studentId;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    // TODO(w03): Column ของรูปวงกลม (ClipOval + Image.asset 120x120),
    // ชื่อ (headlineSmall) และ 'รหัสนักศึกษา $studentId'
    return const Placeholder(fallbackHeight: 180);
  }
}
