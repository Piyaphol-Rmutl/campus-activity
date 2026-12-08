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

  factory Student.fromCsv(String line) {
    final cols = line.split(',').map((c) => c.trim()).toList();
    if (cols.length < 4) {
      throw FormatException('bad student row: $line');
    }
    final email = cols.length > 4 ? cols[4] : '';
    return Student(
      id: cols[0],
      name: cols[1],
      major: cols[2],
      year: int.parse(cols[3]),
      email: email.isEmpty ? null : email,
    );
  }
}
