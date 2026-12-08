import 'package:activity_core/activity_core.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

void main() {
  group('Activity', () {
    test('fromJson อ่านทุกฟิลด์และค่าเริ่มต้น', () {
      final a = Activity.fromJson({
        'id': 'a1',
        'title': 'ปลูกป่า',
        'category': 'volunteer',
        'venue': 'ดอยสุเทพ',
        'start': '2026-11-08T07:00:00',
        'hours': 8,
        'capacity': 60,
        'lat': 18.8,
        'lng': 98,
      });
      expect(a.title, 'ปลูกป่า');
      expect(a.category, ActivityCategory.volunteer);
      expect(a.start, DateTime(2026, 11, 8, 7));
      expect(a.enrolled, 0);
      expect(a.description, '');
      expect(a.longitude, 98.0);
    });

    test('fromJson ไม่มีพิกัดได้ (null)', () {
      final a = Activity.fromJson(activity('x').toJson());
      expect(a.latitude, isNull);
    });

    test('ประเภทที่ไม่รู้จักโยน FormatException', () {
      expect(
        () => ActivityCategory.fromName('party'),
        throwsFormatException,
      );
    });

    test('seatsLeft และ isFull', () {
      expect(activity('a', capacity: 10, enrolled: 7).seatsLeft, 3);
      expect(activity('a', capacity: 10, enrolled: 7).isFull, isFalse);
      expect(activity('a', capacity: 10, enrolled: 10).isFull, isTrue);
      expect(activity('a', capacity: 10, enrolled: 12).seatsLeft, 0);
    });

    test('toJson แล้ว fromJson ได้ค่าเดิม', () {
      final a = activity('a', enrolled: 4);
      final b = Activity.fromJson(a.toJson());
      expect(b.toJson(), a.toJson());
    });
  });

  group('Student', () {
    test('fromCsv ตัดช่องว่างและอ่านชั้นปี', () {
      final s = Student.fromCsv(
        ' 1 , สมหญิง , คอมพิวเตอร์ , 3 , a@b.c',
      );
      expect(s.name, 'สมหญิง');
      expect(s.year, 3);
      expect(s.contact, 'a@b.c');
    });

    test('อีเมลว่างเป็น null', () {
      final s = Student.fromCsv('1,ธนากร,คอมพิวเตอร์,3,');
      expect(s.email, isNull);
      expect(s.contact, 'ไม่ระบุอีเมล');
    });

    test('คอลัมน์ไม่ครบโยน FormatException', () {
      expect(() => Student.fromCsv('1,ธนากร'), throwsFormatException);
    });
  });

  group('Registration', () {
    test('checkIn คืนสำเนาใหม่ ตัวเดิมไม่เปลี่ยน', () {
      final r = registration('a1');
      final c = r.checkIn(DateTime(2026, 12, 1, 9));
      expect(r.status, RegistrationStatus.registered);
      expect(c.status, RegistrationStatus.checkedIn);
      expect(c.checkedInAt, DateTime(2026, 12, 1, 9));
    });

    test('toJson/fromJson รักษาสถานะ', () {
      final r = registration('a1').checkIn(DateTime(2026, 12, 1));
      final back = Registration.fromJson(r.toJson());
      expect(back.status, RegistrationStatus.checkedIn);
      expect(back.checkedInAt, r.checkedInAt);
    });
  });
}
