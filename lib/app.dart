import 'package:activity_core/activity_core.dart';
import 'package:flutter/material.dart';

import 'data/demo_data.dart';
import 'ui/profile/profile_page.dart';

/// สีหลักของแอปกิจกรรมนักศึกษา
const kBrandColor = Color(0xFF3949AB);

class CampusActivityApp extends StatelessWidget {
  const CampusActivityApp({super.key, required this.data});

  final DemoData data;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Activity',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: kBrandColor)),
      home: ProfilePage(
        student: data.student,
        summary: summarizeHours(data.myRegistrations, data.activities),
      ),
    );
  }
}
