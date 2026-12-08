import 'activity.dart';

/// ฟังก์ชันจัดการรายการกิจกรรมด้วยคอลเลกชัน
extension ActivityCatalog on Iterable<Activity> {
  List<Activity> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return toList();
    return where(
      (a) =>
          a.title.toLowerCase().contains(q) ||
          a.venue.toLowerCase().contains(q),
    ).toList();
  }

  List<Activity> upcoming(DateTime now) =>
      where((a) => a.start.isAfter(now)).toList()
        ..sort((a, b) => a.start.compareTo(b.start));

  /// จัดกลุ่มตามประเภท
  Map<ActivityCategory, List<Activity>> groupByCategory() {
    final groups = <ActivityCategory, List<Activity>>{};
    for (final a in this) {
      groups.putIfAbsent(a.category, () => []).add(a);
    }
    return groups;
  }
}
