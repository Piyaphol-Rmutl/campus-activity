/// นักศึกษาหนึ่งคน
class Student {
  const Student({
    required this.id,
    required this.name,
    required this.major,
    required this.year,
    this.email,
  });

  final String id;
  final String name;
  final String major;
  final int year;

  /// อีเมลอาจว่างได้ (null)
  final String? email;

  /// ข้อความติดต่อ ใช้ค่าแทนเมื่อไม่มีอีเมล
  String get contact => email ?? 'ไม่ระบุอีเมล';

  // TODO(w02): แปลงหนึ่งบรรทัด CSV "id,name,major,year,email"
  factory Student.fromCsv(String line) {
    // ตัดช่องว่างทุกคอลัมน์, น้อยกว่า 4 คอลัมน์ให้โยน FormatException
    // อีเมลว่างให้เป็น null
    throw UnimplementedError('TODO(w02)');
  }
}
