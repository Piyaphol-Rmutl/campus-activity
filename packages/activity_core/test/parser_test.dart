import 'package:activity_core/activity_core.dart';
import 'package:activity_core/activity_io.dart';
import 'package:test/test.dart';

void main() {
  test('parseActivities อ่านอาร์เรย์ JSON', () {
    final list = parseActivities(
      '[{"id":"a1","title":"t","category":"sport","venue":"v",'
      '"start":"2026-12-01T09:00:00","hours":2,"capacity":5}]',
    );
    expect(list.single.category, ActivityCategory.sport);
  });

  test('parseStudents ข้ามหัวตารางและบรรทัดว่าง', () {
    final list = parseStudents(
      'id,name,major,year,email\n1,ก,คอม,1,\n\n2,ข,คอม,2,b@x\n',
    );
    expect(list.map((s) => s.id), ['1', '2']);
  });

  test('loadActivities อ่านไฟล์จริงแบบ Future', () async {
    final list = await loadActivities('data/activities.json');
    expect(list, hasLength(10));
    expect(list.every((a) => a.latitude != null), isTrue);
  });

  test('ข้อมูลตัวอย่างของ สมหญิง ได้ 14 ชม. รอ 3 ชม.', () async {
    final (activities, regs) = await (
      loadActivities('data/activities.json'),
      loadRegistrations('data/registrations.json'),
    ).wait;
    final mine = regs.where((r) => r.studentId == '66543206012-3');
    final sum = summarizeHours(mine, activities);
    expect(sum.earned, 14);
    expect(sum.pending, 3);
  });

  test('ไฟล์ไม่มีอยู่ทำให้ Future ล้มเหลว', () {
    expect(loadStudents('data/none.csv'), throwsA(anything));
  });
}
