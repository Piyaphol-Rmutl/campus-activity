/// สถานะการลงทะเบียน
enum RegistrationStatus { registered, checkedIn, cancelled }

/// การลงทะเบียนของนักศึกษาหนึ่งคนในกิจกรรมหนึ่ง
class Registration {
  const Registration({
    required this.activityId,
    required this.studentId,
    required this.registeredAt,
    this.status = RegistrationStatus.registered,
    this.checkedInAt,
  });

  final String activityId;
  final String studentId;
  final DateTime registeredAt;
  final RegistrationStatus status;
  final DateTime? checkedInAt;

  bool get isActive => status != RegistrationStatus.cancelled;

  /// คืนสำเนาที่เช็กอินแล้ว (ไม่แก้ตัวเดิม)
  Registration checkIn(DateTime at) => Registration(
    activityId: activityId,
    studentId: studentId,
    registeredAt: registeredAt,
    status: RegistrationStatus.checkedIn,
    checkedInAt: at,
  );

  factory Registration.fromJson(Map<String, dynamic> json) {
    final checkedIn = json['checkedInAt'] as String?;
    return Registration(
      activityId: json['activityId'] as String,
      studentId: json['studentId'] as String,
      registeredAt: DateTime.parse(json['registeredAt'] as String),
      status: RegistrationStatus.values.byName(
        json['status'] as String? ?? 'registered',
      ),
      checkedInAt: checkedIn == null ? null : DateTime.parse(checkedIn),
    );
  }

  Map<String, dynamic> toJson() => {
    'activityId': activityId,
    'studentId': studentId,
    'registeredAt': registeredAt.toIso8601String(),
    'status': status.name,
    if (checkedInAt != null)
      'checkedInAt': checkedInAt!.toIso8601String(),
  };
}
