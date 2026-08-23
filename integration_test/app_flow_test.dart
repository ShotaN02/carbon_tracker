
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:carbon_tracker_full/firebase_options.dart';
import 'package:carbon_tracker_full/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
  });

  group('Carbon Tracker End-to-End Integration Suite', () {
    testWidgets('IT001 - Application launches to onboarding', (tester) async {
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.pumpAndSettle();
      expect(find.text('Track emissions clearly'), findsOneWidget);
    });

    testWidgets('IT002 - User can progress through onboarding', (tester) async {
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Know your top driver'), findsOneWidget);
    });

    testWidgets('IT003 - User can reach final onboarding page', (tester) async {
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Get Started'), findsOneWidget);
    });

    testWidgets('IT004 - User can enter login screen from onboarding', (tester) async {
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      expect(find.text('WELCOME BACK'), findsOneWidget);
    });

    testWidgets('IT005 - Complete onboarding navigation reaches Login', (tester) async {
      await tester.pumpWidget(const CarbonTrackerApp());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      expect(find.text('WELCOME BACK'), findsOneWidget);
    });
  });
}
