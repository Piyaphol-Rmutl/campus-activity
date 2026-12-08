import 'activity.dart';
import 'registration.dart';

/// ชั่วโมงกิจกรรมที่ต้องสะสมให้ครบ (ค่าตัวอย่างของรายวิชา)
const kRequiredHours = 60;

/// สรุปชั่วโมงกิจกรรมของนักศึกษาหนึ่งคน
class HoursSummary {
  const HoursSummary({
    required this.earned,
    required this.pending,
    required this.byCategory,
  });

  /// ชั่วโมงที่ได้แล้ว (เช็กอินแล้ว)
  final int earned;

  /// ชั่วโมงที่รอเข้าร่วม (ลงทะเบียนแล้วแต่ยังไม่เช็กอิน)
  final int pending;

  /// ชั่วโมงที่ได้แล้วแยกตามประเภท
  final Map<ActivityCategory, int> byCategory;

  /// สัดส่วนความก้าวหน้า 0.0–1.0
  double progress([int required = kRequiredHours]) =>
      earned >= required ? 1.0 : earned / required;
}

// TODO(w02): คำนวณชั่วโมงจากการลงทะเบียน
HoursSummary summarizeHours(
  Iterable<Registration> registrations,
  Iterable<Activity> activities,
) {
  // checkedIn -> earned และ byCategory, registered -> pending
  // cancelled และกิจกรรมที่หาไม่พบ -> ไม่นับ
  throw UnimplementedError('TODO(w02)');
}
