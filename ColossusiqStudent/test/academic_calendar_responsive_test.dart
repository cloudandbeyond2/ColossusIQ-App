import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:student_app/screens/academics/academic_calendar_screen.dart';

void main() {
  testWidgets('academic calendar controls fit a phone-width viewport', (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));

    for (final width in [375.0, 427.0]) {
      await tester.binding.setSurfaceSize(Size(width, 812));
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: AcademicCalendarScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('October 2026'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
