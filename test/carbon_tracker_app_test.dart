
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_tracker_full/main.dart';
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
  group('Application and Onboarding Test Suite', () {
    testWidgets('TC001 - Carbon Tracker application can be created', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      expect(find.byType(CarbonTrackerApp), findsOneWidget);
    });

    testWidgets('TC002 - Onboarding screen is displayed at startup', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      expect(find.byType(OnboardingScreen), findsOneWidget);
    });

    testWidgets('TC003 - First onboarding title is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      expect(find.text('Track emissions clearly'), findsOneWidget);
    });

    testWidgets('TC004 - First onboarding description is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      expect(find.textContaining('Monitor transport'), findsOneWidget);
    });

    testWidgets('TC005 - Skip button is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      expect(find.text('Skip'), findsOneWidget);
    });

    testWidgets('TC006 - Next button is displayed on first page', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      expect(find.text('Next'), findsOneWidget);
    });

    testWidgets('TC007 - Next moves to second onboarding page', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Know your top driver'), findsOneWidget);
    });

    testWidgets('TC008 - Second onboarding description is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.textContaining('highest carbon footprint'), findsOneWidget);
    });

    testWidgets('TC009 - Second page still has Next button', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Next'), findsOneWidget);
    });

    testWidgets('TC010 - Next moves to third onboarding page', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Build greener habits'), findsOneWidget);
    });

    testWidgets('TC011 - Third onboarding description is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Add activities'), findsOneWidget);
    });

    testWidgets('TC012 - Get Started replaces Next on final page', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Get Started'), findsOneWidget);
      expect(find.text('Next'), findsNothing);
    });

    testWidgets('TC013 - Get Started opens Login screen', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('TC014 - Skip opens Login screen', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('TC015 - Onboarding has exactly one primary action button', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const CarbonTrackerApp());
      expect(find.byType(FilledButton), findsOneWidget);
    });
  });
}