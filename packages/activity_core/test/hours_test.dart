import 'package:activity_core/activity_core.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

void main() {
  final activities = [
    activity('a', hours: 6, category: ActivityCategory.sport),
    activity('b', hours: 3, category: ActivityCategory.sport),
    activity('c', hours: 8, category: ActivityCategory.volunteer),
    activity('d', hours: 2),
  ];

  test('นับเฉพาะที่เช็กอินเป็นชั่วโมงที่ได้', () {
    final sum = summarizeHours([
      registration('a', RegistrationStatus.checkedIn),
      registration('c', RegistrationStatus.checkedIn),
      registration('b'),
    ], activities);
    expect(sum.earned, 14);
    expect(sum.pending, 3);
  });

  test('ไม่นับที่ยกเลิก และข้ามกิจกรรมที่ไม่พบ', () {
    final sum = summarizeHours([
      registration('d', RegistrationStatus.cancelled),
      registration('zzz', RegistrationStatus.checkedIn),
    ], activities);
    expect(sum.earned, 0);
    expect(sum.pending, 0);
  });

  test('แยกชั่วโมงตามประเภท', () {
    final sum = summarizeHours([
      registration('a', RegistrationStatus.checkedIn),
      registration('b', RegistrationStatus.checkedIn),
      registration('c', RegistrationStatus.checkedIn),
    ], activities);
    expect(sum.byCategory, {
      ActivityCategory.sport: 9,
      ActivityCategory.volunteer: 8,
    });
  });

  test('progress ไม่เกิน 1.0', () {
    const sum = HoursSummary(earned: 90, pending: 0, byCategory: {});
    expect(sum.progress(), 1.0);
    const half = HoursSummary(earned: 30, pending: 0, byCategory: {});
    expect(half.progress(), 0.5);
  });
}
