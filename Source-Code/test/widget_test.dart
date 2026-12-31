import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:slope_safe/app.dart';
import 'package:slope_safe/models/daily_tip.dart';
import 'package:slope_safe/screens/emergency_quick_ref_screen.dart';
import 'package:slope_safe/screens/flashcards_screen.dart';
import 'package:slope_safe/screens/quiz_screen.dart';
import 'package:slope_safe/screens/search_screen.dart';

void main() {
  testWidgets('MainShell renders 5-tab bottom navigation on phone',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: MainShell()));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('MainShell renders navigation rail on tablet', (tester) async {
    tester.view.physicalSize = const Size(900, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: MainShell()));
    expect(find.text('SlopeSafe'), findsWidgets);
    expect(find.text('Daily Safety Tip'), findsOneWidget);
  });

  testWidgets('EmergencyQuickRefScreen displays 112 helpline', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: EmergencyQuickRefScreen()),
    );
    expect(find.text('EMERGENCY: CALL 112'), findsOneWidget);
    expect(find.text('112 — National Emergency'), findsOneWidget);
  });

  testWidgets('SearchScreen shows no-results state for unknown query',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: SearchScreen(initialQuery: 'zzzzunknownterm')),
    );
    expect(find.text('No results found'), findsOneWidget);
  });

  testWidgets('FlashcardsScreen flips and advances cards', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FlashcardsScreen()));
    expect(find.text('Card 1 of 5'), findsOneWidget);
    await tester.tap(find.text('Flip Card'));
    await tester.pumpAndSettle();
    expect(find.text('ANSWER'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Card 2 of 5'), findsOneWidget);
  });

  testWidgets('QuizScreen selects and submits an answer', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuizScreen()));
    expect(find.text('Question 1 of 5'), findsOneWidget);
    await tester.tap(find.text('Heavy or prolonged rainfall'));
    await tester.pump();
    await tester.tap(find.text('Submit Answer'));
    await tester.pump();
    expect(find.text('Correct!'), findsOneWidget);
  });

  test('getDailyTip returns a valid tip for any date', () {
    final tip = getDailyTip(DateTime(2026, 12, 31));
    expect(tip.title, isNotEmpty);
    expect(tip.explanation, isNotEmpty);
  });
}
