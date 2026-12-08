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

HoursSummary summarizeHours(
  Iterable<Registration> registrations,
  Iterable<Activity> activities,
) {
  final byId = {for (final a in activities) a.id: a};
  var earned = 0;
  var pending = 0;
  final byCategory = <ActivityCategory, int>{};
  for (final r in registrations) {
    final activity = byId[r.activityId];
    if (activity == null) continue;
    switch (r.status) {
      case RegistrationStatus.checkedIn:
        earned += activity.hours;
        byCategory.update(
          activity.category,
          (h) => h + activity.hours,
          ifAbsent: () => activity.hours,
        );
      case RegistrationStatus.registered:
        pending += activity.hours;
      case RegistrationStatus.cancelled:
        break;
    }
  }
  return HoursSummary(
    earned: earned,
    pending: pending,
    byCategory: byCategory,
  );
}
