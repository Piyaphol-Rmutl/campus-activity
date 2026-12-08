// ใบงานที่ 1: ตรวจว่าแอปเปลี่ยนชื่อ สี และข้อความแล้ว
import 'package:campus_activity/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('แอปชื่อ Campus Activity และไม่มีแถบ DEBUG', (
    tester,
  ) async {
    app.main();
    await tester.pumpAndSettle();

    final materialApp = tester.widget<MaterialApp>(
      find.byType(MaterialApp),
    );
    expect(materialApp.title, 'Campus Activity');
    expect(materialApp.debugShowCheckedModeBanner, isFalse);
  });

  testWidgets('ใช้สีหลักจาก kBrandColor', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(Scaffold));
    final expected = ColorScheme.fromSeed(
      seedColor: const Color(0xFF3949AB),
    );
    expect(Theme.of(context).colorScheme.primary, expected.primary);
  });

  testWidgets('หน้าแรกแสดงหัวข้อภาษาไทยและนับจำนวนครั้งที่กด', (
    tester,
  ) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('กิจกรรมนักศึกษา'), findsOneWidget);
    expect(find.text('กิจกรรมที่สนใจ'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
