// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility that Flutter provides. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:i_am_rich/main.dart';

void main() {
  testWidgets('about tab renders profile info', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text('About'), findsOneWidget);
    expect(find.text('Experience'), findsOneWidget);
    expect(find.text('Contact'), findsOneWidget);
    expect(find.text('Muhammad Abbas Bangash'), findsOneWidget);
    expect(find.text('Flutter developer • Curious builder'), findsOneWidget);
  });

  testWidgets('contact tab validates and submits form', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.tap(find.text('Contact'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, 'Your name'), 'Test User');
    await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'test@example.com');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Project idea or hello'),
      'Looking to build a Flutter showcase app.',
    );

    await tester.tap(find.text('Send message'));
    await tester.pump(); // Start the SnackBar animation.
    await tester.pump(const Duration(seconds: 1));

    expect(find.textContaining('Thanks Test User'), findsOneWidget);
  });

  testWidgets('theme toggles via app bar action', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    final Finder toggleButton = find.byTooltip('Toggle theme');
    expect(toggleButton, findsOneWidget);
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);

    await tester.tap(toggleButton);
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.light_mode), findsOneWidget);
  });

  testWidgets('about tab shows skills and project ideas', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text('Key skills'), findsOneWidget);
    expect(find.text('Project ideas to explore'), findsOneWidget);
    expect(find.text('Timeline'), findsOneWidget);
    expect(find.text('Resources I share'), findsOneWidget);
    expect(find.text('Highlights'), findsOneWidget);
    expect(find.text('Testimonials'), findsOneWidget);

    await tester.tap(find.text('Habit Coach'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Streak-based habit tracker'), findsOneWidget);
  });

  testWidgets('quick actions surface snackbars', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.tap(find.text('Quick call'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Call slot shared'), findsOneWidget);

    await tester.tap(find.text('See resume'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Resume link copied'), findsOneWidget);
  });

  testWidgets('showcase tab filters case studies', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.tap(find.text('Showcase'));
    await tester.pumpAndSettle();

    expect(find.text('Wellness Companion'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Web'));
    await tester.pumpAndSettle();

    expect(find.text('Analytics Snapshot'), findsOneWidget);
    expect(find.text('Wellness Companion'), findsNothing);
  });

  testWidgets('contact tab shows FAQ answers', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.tap(find.text('Contact'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('What does collaboration look like?'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Lightweight async updates'), findsOneWidget);
  });

  testWidgets('resource links show snackbar on copy', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.tap(find.text('Design handoff checklist'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.copy).first);
    await tester.pumpAndSettle();

    expect(find.textContaining('link copied'), findsOneWidget);
  });

  testWidgets('contact tab shows inquiry flow stages', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.tap(find.text('Contact'));
    await tester.pumpAndSettle();

    expect(find.text('Inquiry flow'), findsOneWidget);
    expect(find.text('Discovery'), findsOneWidget);
    expect(find.text('Scope outline'), findsOneWidget);
  });
}
