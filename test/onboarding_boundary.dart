
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_tracker_full/screens/onboarding/onboarding_screen.dart';
import 'package:carbon_tracker_full/screens/auth/login_screen.dart';

void setTestViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

void main() {
  group('Onboarding Boundary and Exception Test Suite', () {
    testWidgets('TC096 - Onboarding can be rendered directly', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      expect(find.byType(OnboardingScreen), findsOneWidget);
    });

    testWidgets('TC097 - Onboarding starts at first page', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      expect(find.text('Track emissions clearly'), findsOneWidget);
      expect(find.text('Know your top driver'), findsNothing);
    });

    testWidgets('TC098 - First page has one Skip control', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      expect(find.text('Skip'), findsOneWidget);
    });

    testWidgets('TC099 - First page has one Next control', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      expect(find.text('Next'), findsOneWidget);
    });

    testWidgets('TC100 - Final page does not show Next', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Next'), findsNothing);
    });

    testWidgets('TC101 - Final page shows Get Started exactly once', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Get Started'), findsOneWidget);
    });

    testWidgets('TC102 - Page 2 can return to page 1 by swipe', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Know your top driver'), findsOneWidget);
      await tester.drag(find.byType(PageView), const Offset(600, 0));
      await tester.pumpAndSettle();
      expect(find.text('Track emissions clearly'), findsOneWidget);
    });

    testWidgets('TC103 - Page 3 can be reached by swiping left twice', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      await tester.drag(find.byType(PageView), const Offset(-600, 0));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(PageView), const Offset(-600, 0));
      await tester.pumpAndSettle();
      expect(find.text('Build greener habits'), findsOneWidget);
    });

    testWidgets('TC104 - Skip from first page reaches Login', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('TC105 - Final action reaches Login without Firebase interaction', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });
  });
}
