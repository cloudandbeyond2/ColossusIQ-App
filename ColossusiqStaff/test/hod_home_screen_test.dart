import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staff_app/screens/hod/hod_home_screen.dart';

void main() {
  testWidgets('HOD dashboard has no layout overflow at responsive widths', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HodHomeScreen(onOpenSubScreen: (_, {title, badge}) {}),
        ),
      ),
    );

    for (final width in [
      320.0,
      360.0,
      375.0,
      390.0,
      414.0,
      480.0,
      600.0,
      639.0,
      640.0,
      641.0,
      768.0,
      1024.0,
      1039.0,
      1040.0,
      1041.0,
      1280.0,
    ]) {
      tester.view.physicalSize = Size(width, 1000);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: 'Viewport width: $width');
    }
  });
}
