import 'package:flutter/material.dart';

/// แถวข้อมูลหนึ่งรายการ: ไอคอน + หัวข้อ + ค่า
class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    // TODO(w03): Row ของ Icon (สี primary), ช่องว่าง 16,
    // Text('$label: ') ตัวหนา และ Expanded(Text(value))
    return const Placeholder(fallbackHeight: 40);
  }
}
