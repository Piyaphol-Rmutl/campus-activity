import 'package:activity_core/activity_core.dart';
import 'package:flutter/material.dart';

/// การ์ดแสดงชั่วโมงกิจกรรมสะสมเทียบกับที่ต้องมี
class HoursCard extends StatelessWidget {
  const HoursCard({
    super.key,
    required this.summary,
    this.required = kRequiredHours,
  });

  final HoursSummary summary;
  final int required;

  @override
  Widget build(BuildContext context) {
    // TODO(w03): Card > Padding(16) > Column ที่มีหัวข้อ
    // 'ชั่วโมงกิจกรรมสะสม', LinearProgressIndicator,
    // '${summary.earned} / $required ชั่วโมง' และ
    // 'รอเข้าร่วม ${summary.pending} ชั่วโมง' (เมื่อมากกว่า 0)
    return const Placeholder(fallbackHeight: 100);
  }
}
