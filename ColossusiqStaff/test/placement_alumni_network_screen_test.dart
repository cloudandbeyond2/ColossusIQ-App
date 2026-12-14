import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staff_app/screens/placement/placement_alumni_network_screen.dart';

void main() {
  testWidgets('Alumni Network filters fit narrow and wide layouts', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: PlacementAlumniNetworkScreen()),
    );

    for (final width in [390.0, 414.0, 600.0, 700.0, 1280.0]) {
      tester.view.physicalSize = Size(width, 900);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: 'Viewport width: $width');
    }
  });
}
