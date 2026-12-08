import 'package:activity_core/activity_core.dart';

Activity activity(
  String id, {
  ActivityCategory category = ActivityCategory.academic,
  String title = 'กิจกรรม',
  String venue = 'อาคาร',
  DateTime? start,
  int hours = 3,
  int capacity = 10,
  int enrolled = 0,
}) => Activity(
  id: id,
  title: title,
  category: category,
  venue: venue,
  start: start ?? DateTime(2026, 12, 1),
  hours: hours,
  capacity: capacity,
  enrolled: enrolled,
);

Registration registration(
  String activityId, [
  RegistrationStatus status = RegistrationStatus.registered,
]) => Registration(
  activityId: activityId,
  studentId: 's1',
  registeredAt: DateTime(2026, 11, 1),
  status: status,
);
