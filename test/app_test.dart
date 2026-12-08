// ใบงานที่ 1: ชื่อแอป สีหลัก และไม่มีแถบ DEBUG
import 'package:campus_activity/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('แอปชื่อ Campus Activity และไม่มีแถบ DEBUG', (
    tester,
  ) async {
    await pumpApp(tester);
    final materialApp = tester.widget<MaterialApp>(
      find.byType(MaterialApp),
    );
    expect(materialApp.title, 'Campus Activity');
    expect(materialApp.debugShowCheckedModeBanner, isFalse);
  });

  testWidgets('ใช้สีหลักจาก kBrandColor', (tester) async {
    await pumpApp(tester);
    final context = tester.element(find.byType(Scaffold).first);
    final expected = ColorScheme.fromSeed(seedColor: kBrandColor);
    expect(Theme.of(context).colorScheme.primary, expected.primary);
  });
}
