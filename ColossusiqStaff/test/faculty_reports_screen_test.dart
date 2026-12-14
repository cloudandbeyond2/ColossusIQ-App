import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staff_app/screens/faculty/faculty_reports_screen.dart';

void main() {
  testWidgets('faculty reports screen does not overflow at phone width', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(350, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: FacultyReportsScreen()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('schedule empty-state text fits at phone width', (tester) async {
    tester.view.physicalSize = const Size(350, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: FacultyReportsScreen()));
    await tester.ensureVisible(find.text('Automated Schedules (0)'));
    await tester.tap(find.text('Automated Schedules (0)'));
    await tester.pumpAndSettle();

    expect(find.text('No schedules yet'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
