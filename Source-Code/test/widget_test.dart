import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:slope_safe/app.dart';

void main() {
  testWidgets('SlopeSafe renders bottom navigation on phone', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SlopeSafeApp());
    expect(find.text('SlopeSafe'), findsWidgets);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('SlopeSafe renders navigation rail on tablet', (tester) async {
    tester.view.physicalSize = const Size(900, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SlopeSafeApp());
    expect(find.text('SlopeSafe'), findsWidgets);
    expect(find.text('Quick Actions'), findsOneWidget);
  });
}
