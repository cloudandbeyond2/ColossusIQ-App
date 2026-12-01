import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staff_app/screens/hod/hod_skill_intelligence_screen.dart';

void main() {
  testWidgets('HOD filter toolbar fits narrow and wide layouts', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HodSkillIntelligenceScreen()),
    );

    for (final width in [320.0, 375.0, 600.0, 768.0, 1280.0]) {
      tester.view.physicalSize = Size(width, 1000);
      await tester.pumpAndSettle();

      expect(find.text('Sync Live Data'), findsOneWidget);
      expect(
        tester.takeException(),
        isNull,
        reason: 'Viewport width: $width',
      );
    }

    expect(
      tester.widget<Text>(find.text('STUDENTS EVALUATED')).textAlign,
      TextAlign.center,
    );
    expect(
      tester.widget<Text>(find.text('2').first).textAlign,
      TextAlign.center,
    );
  });

  testWidgets('Plan Bridge opens the dialog with the selected skill', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 1000);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HodSkillIntelligenceScreen()),
    );

    final planBridgeButton = find.text('Plan Bridge').first;
    await tester.ensureVisible(planBridgeButton);
    await tester.tap(planBridgeButton);
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextFormField &&
            widget.initialValue ==
                'Database Management Systems (CS3492) Remedial Workshop',
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextFormField &&
            widget.initialValue == 'Database Management Systems (CS3492)',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('HOD bridge courses can be scheduled from the bridge tab', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 1000);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HodSkillIntelligenceScreen()),
    );

    final bridgeTab = find.text('Bridge Courses (3)');
    await tester.ensureVisible(bridgeTab);
    await tester.tap(bridgeTab);
    await tester.pumpAndSettle();

    expect(
      find.text('Active Skill Remediation & Bridge Tracks'),
      findsOneWidget,
    );
    expect(find.text('NoSQL Distributed Consistency'), findsOneWidget);

    final createButton = find.text('New Bridge Course');
    await tester.ensureVisible(createButton);
    await tester.tap(createButton);
    await tester.pumpAndSettle();

    final titleField = find.byWidgetPredicate(
      (widget) =>
          widget is TextField &&
          widget.decoration?.hintText ==
              'e.g. AWS Cloud Native Practitioner Sprint',
    );
    final skillField = find.byWidgetPredicate(
      (widget) =>
          widget is TextField &&
          widget.decoration?.hintText ==
              'e.g. Cloud Architecture (AWS / Azure / GCP)',
    );
    await tester.enterText(titleField, 'Cloud Remedial Workshop');
    await tester.enterText(skillField, 'Cloud Computing');
    await tester.tap(find.text('Deploy Intervention'));
    await tester.pumpAndSettle();

    expect(find.text('Bridge Courses (4)'), findsOneWidget);
    await tester.ensureVisible(find.text('Cloud Remedial Workshop'));
    await tester.pumpAndSettle();
    expect(find.text('Cloud Remedial Workshop'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
