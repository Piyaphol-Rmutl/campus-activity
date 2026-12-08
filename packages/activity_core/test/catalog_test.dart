import 'package:activity_core/activity_core.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

void main() {
  final list = [
    activity('a', title: 'Flutter Camp', start: DateTime(2026, 12, 3)),
    activity(
      'b',
      title: 'ปลูกป่า',
      venue: 'ดอยสุเทพ',
      category: ActivityCategory.volunteer,
      start: DateTime(2026, 11, 1),
    ),
    activity(
      'c',
      title: 'กีฬาสี',
      category: ActivityCategory.sport,
      start: DateTime(2026, 12, 1),
    ),
  ];

  test('search ไม่สนตัวพิมพ์ และค้นในสถานที่ด้วย', () {
    expect(list.search('flutter').map((a) => a.id), ['a']);
    expect(list.search('ดอย').map((a) => a.id), ['b']);
    expect(list.search('  '), hasLength(3));
  });

  test('upcoming กรองที่ผ่านไปแล้ว และเรียงตามวันเริ่ม', () {
    final ids = list.upcoming(DateTime(2026, 11, 15)).map((a) => a.id);
    expect(ids, ['c', 'a']);
  });

  test('groupByCategory', () {
    final groups = list.groupByCategory();
    expect(groups[ActivityCategory.academic]!.single.id, 'a');
    expect(groups.keys, hasLength(3));
  });
}
