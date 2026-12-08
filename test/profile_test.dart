// ใบงานที่ 3: หน้าโปรไฟล์นักศึกษา
import 'package:activity_core/activity_core.dart';
import 'package:campus_activity/ui/profile/widgets/hours_card.dart';
import 'package:campus_activity/ui/profile/widgets/info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('แสดงชื่อ รหัส และรูปโปรไฟล์จากแอสเซต', (tester) async {
    await pumpApp(tester);
    expect(find.text('โปรไฟล์นักศึกษา'), findsOneWidget);
    expect(find.text('สมหญิง ใจดี'), findsOneWidget);
    expect(find.text('รหัสนักศึกษา 66543206012-3'), findsOneWidget);
    final image = tester.widget<Image>(find.byType(Image));
    expect(
      (image.image as AssetImage).assetName,
      'assets/images/avatar.png',
    );
  });

  testWidgets('แสดง InfoRow สาขา ชั้นปี อีเมล', (tester) async {
    await pumpApp(tester);
    expect(find.byType(InfoRow), findsNWidgets(3));
    expect(find.text('วิศวกรรมคอมพิวเตอร์'), findsOneWidget);
    expect(find.text('somying.j@rmutl.ac.th'), findsOneWidget);
  });

  testWidgets('การ์ดชั่วโมงแสดงชั่วโมงที่ได้และที่รอ', (tester) async {
    await pumpApp(tester);
    expect(find.text('14 / 60 ชั่วโมง'), findsOneWidget);
    expect(find.text('รอเข้าร่วม 3 ชั่วโมง'), findsOneWidget);
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, closeTo(14 / 60, 0.001));
  });

  testWidgets('HoursCard ไม่แสดงบรรทัดรอเมื่อไม่มีชั่วโมงรอ', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: HoursCard(
            summary: HoursSummary(
              earned: 60,
              pending: 0,
              byCategory: {},
            ),
          ),
        ),
      ),
    );
    expect(find.text('60 / 60 ชั่วโมง'), findsOneWidget);
    expect(find.textContaining('รอเข้าร่วม'), findsNothing);
  });

  testWidgets('InfoRow ข้อความยาวไม่ล้นจอ', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: InfoRow(
            icon: Icons.email,
            label: 'อีเมล',
            value: 'a.very.long.email.address.for.testing@rmutl.ac.th',
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
