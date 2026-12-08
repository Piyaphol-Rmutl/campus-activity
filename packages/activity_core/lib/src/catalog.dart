import 'activity.dart';

/// ฟังก์ชันจัดการรายการกิจกรรมด้วยคอลเลกชัน
extension ActivityCatalog on Iterable<Activity> {
  // TODO(w02): ค้นหาจากชื่อหรือสถานที่ (ไม่สนตัวพิมพ์เล็ก/ใหญ่)
  List<Activity> search(String query) =>
      throw UnimplementedError('TODO(w02)');

  // TODO(w02): กิจกรรมที่ยังไม่เริ่ม เรียงจากใกล้ที่สุด
  List<Activity> upcoming(DateTime now) =>
      throw UnimplementedError('TODO(w02)');

  /// จัดกลุ่มตามประเภท
  Map<ActivityCategory, List<Activity>> groupByCategory() {
    final groups = <ActivityCategory, List<Activity>>{};
    for (final a in this) {
      groups.putIfAbsent(a.category, () => []).add(a);
    }
    return groups;
  }
}
