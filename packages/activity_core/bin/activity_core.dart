import 'package:activity_core/activity_core.dart';
import 'package:activity_core/activity_io.dart';

/// สรุปข้อมูลกิจกรรมจากไฟล์ใน data/ (รันด้วย `dart run`)
Future<void> main() async {
  final watch = Stopwatch()..start();
  // โหลดสามไฟล์พร้อมกันด้วย Future (record .wait)
  final (activities, students, registrations) = await (
    loadActivities('data/activities.json'),
    loadStudents('data/students.csv'),
    loadRegistrations('data/registrations.json'),
  ).wait;
  print(
    'โหลด ${activities.length} กิจกรรม '
    '${students.length} คน ใน ${watch.elapsedMilliseconds} ms',
  );

  final now = DateTime(2026, 11, 15);
  print('\nกิจกรรมที่กำลังจะมาถึง:');
  for (final a in activities.upcoming(now).take(3)) {
    final seats = a.isFull ? 'เต็ม' : 'เหลือ ${a.seatsLeft} ที่';
    print('- ${a.title} (${a.category.label}, ${a.hours} ชม., $seats)');
  }

  print('\nชั่วโมงกิจกรรม:');
  for (final s in students) {
    final mine = registrations.where((r) => r.studentId == s.id);
    final sum = summarizeHours(mine, activities);
    final pct = (sum.progress() * 100).toStringAsFixed(0);
    print(
      '${s.name} (${s.contact}) ได้ ${sum.earned} ชม. '
      'รอ ${sum.pending} ชม. [$pct%]',
    );
  }
}
