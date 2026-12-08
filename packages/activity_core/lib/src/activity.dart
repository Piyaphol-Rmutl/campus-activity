/// ประเภทของกิจกรรม พร้อมชื่อภาษาไทยสำหรับแสดงผล
enum ActivityCategory {
  academic('วิชาการ'),
  volunteer('จิตอาสา'),
  sport('กีฬา'),
  culture('ศิลปวัฒนธรรม');

  const ActivityCategory(this.label);

  final String label;

  /// แปลงชื่อจาก JSON เช่น 'sport' เป็นค่า enum
  static ActivityCategory fromName(String name) => values.firstWhere(
    (c) => c.name == name,
    orElse: () => throw FormatException('unknown category: $name'),
  );
}

/// กิจกรรมหนึ่งรายการ
class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.category,
    required this.venue,
    required this.start,
    required this.hours,
    required this.capacity,
    this.enrolled = 0,
    this.description = '',
    this.latitude,
    this.longitude,
  });

  final String id;
  final String title;
  final ActivityCategory category;
  final String venue;
  final DateTime start;

  /// ชั่วโมงกิจกรรมที่ได้รับเมื่อเข้าร่วม
  final int hours;
  final int capacity;

  /// จำนวนผู้ลงทะเบียนแล้ว
  final int enrolled;
  final String description;

  /// พิกัดสถานที่ (ใช้ตอนเช็กอิน) อาจไม่มีก็ได้
  final double? latitude;
  final double? longitude;

  /// จำนวนที่นั่งที่เหลือ (ไม่ติดลบ)
  int get seatsLeft =>
      capacity - enrolled < 0 ? 0 : capacity - enrolled;

  bool get isFull => seatsLeft == 0;

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json['id'] as String,
      title: json['title'] as String,
      category: ActivityCategory.fromName(json['category'] as String),
      venue: json['venue'] as String,
      start: DateTime.parse(json['start'] as String),
      hours: json['hours'] as int,
      capacity: json['capacity'] as int,
      enrolled: json['enrolled'] as int? ?? 0,
      description: json['description'] as String? ?? '',
      latitude: (json['lat'] as num?)?.toDouble(),
      longitude: (json['lng'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'category': category.name,
    'venue': venue,
    'start': start.toIso8601String(),
    'hours': hours,
    'capacity': capacity,
    'enrolled': enrolled,
    'description': description,
    if (latitude != null) 'lat': latitude,
    if (longitude != null) 'lng': longitude,
  };

  Activity copyWith({int? enrolled}) => Activity(
    id: id,
    title: title,
    category: category,
    venue: venue,
    start: start,
    hours: hours,
    capacity: capacity,
    enrolled: enrolled ?? this.enrolled,
    description: description,
    latitude: latitude,
    longitude: longitude,
  );

  @override
  String toString() => 'Activity($id, $title)';
}
