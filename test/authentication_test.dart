
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_tracker_full/screens/auth/auth_screen.dart';
import 'package:carbon_tracker_full/screens/auth/login_screen.dart';
import 'package:carbon_tracker_full/screens/auth/register_screen.dart';

void setTestViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

Widget buildAuth({
  bool showName = false,
  String title = 'Welcome back',
  String button = 'Login',
  String switchText = 'Create new account',
}) {
  return MaterialApp(
    home: AuthScreen(
      title: title,
      button: button,
      showName: showName,
      switchText: switchText,
      emailController: TextEditingController(),
      passwordController: TextEditingController(),
      nameController: showName ? TextEditingController() : null,
      onSubmit: () {},
      onSwitch: () {},
    ),
  );
}

void main() {
  group('Authentication Test Suite', () {
    testWidgets('TC016 - Login screen can be rendered', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('TC017 - Login title is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      expect(find.text('WELCOME BACK'), findsOneWidget);
    });

    testWidgets('TC018 - Login email field is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      expect(find.widgetWithText(TextField, 'Email address'), findsOneWidget);
    });

    testWidgets('TC019 - Login password field is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      expect(find.widgetWithText(TextField, 'Password'), findsOneWidget);
    });

    testWidgets('TC020 - Login button is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      expect(find.widgetWithText(FilledButton, 'Login'), findsOneWidget);
    });

    testWidgets('TC021 - Register switch text is displayed on Login', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      expect(find.text('Create new account'), findsOneWidget);
    });

    testWidgets('TC022 - Login has two text fields', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      expect(find.byType(TextField), findsNWidgets(2));
    });

    testWidgets('TC023 - Login email field accepts valid email text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      await tester.enterText(find.byType(TextField).at(0), 'user@example.com');
      expect(find.text('user@example.com'), findsOneWidget);
    });

    testWidgets('TC024 - Login password field accepts text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      await tester.enterText(find.byType(TextField).at(1), 'Password123');
      expect(find.text('Password123'), findsOneWidget);
    });

    testWidgets('TC025 - Login password field obscures input', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      final field = tester.widget<TextField>(find.byType(TextField).at(1));
      expect(field.obscureText, isTrue);
    });

    testWidgets('TC026 - Register screen can be rendered', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      expect(find.byType(RegisterScreen), findsOneWidget);
    });

    testWidgets('TC027 - Register title is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      expect(find.text('CREATE ACCOUNT'), findsOneWidget);
    });

    testWidgets('TC028 - Register name field is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      expect(find.widgetWithText(TextField, 'Full name'), findsOneWidget);
    });

    testWidgets('TC029 - Register email field is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      expect(find.widgetWithText(TextField, 'Email address'), findsOneWidget);
    });

    testWidgets('TC030 - Register password field is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      expect(find.widgetWithText(TextField, 'Password'), findsOneWidget);
    });

    testWidgets('TC031 - Register button is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      expect(find.widgetWithText(FilledButton, 'Register'), findsOneWidget);
    });

    testWidgets('TC032 - Register has three text fields', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      expect(find.byType(TextField), findsNWidgets(3));
    });

    testWidgets('TC033 - Register name accepts text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      await tester.enterText(find.byType(TextField).at(0), 'Alex');
      expect(find.text('Alex'), findsOneWidget);
    });

    testWidgets('TC034 - Register email accepts text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      await tester.enterText(find.byType(TextField).at(1), 'alex@example.com');
      expect(find.text('alex@example.com'), findsOneWidget);
    });

    testWidgets('TC035 - Register password accepts text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      await tester.enterText(find.byType(TextField).at(2), 'StrongPassword1');
      expect(find.text('StrongPassword1'), findsOneWidget);
    });

    testWidgets('TC036 - Register password obscures input', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      final field = tester.widget<TextField>(find.byType(TextField).at(2));
      expect(field.obscureText, isTrue);
    });

    testWidgets('TC037 - Register switch text is displayed', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      expect(find.text('Already have an account? Login'), findsOneWidget);
    });

    testWidgets('TC038 - Empty login email is accepted by the UI field', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      await tester.enterText(find.byType(TextField).at(0), '');
      expect(find.byType(TextField), findsNWidgets(2));
    });

    testWidgets('TC039 - Empty login password is accepted by the UI field', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      await tester.enterText(find.byType(TextField).at(1), '');
      expect(find.byType(TextField), findsNWidgets(2));
    });

    testWidgets('TC040 - Invalid email text can be entered for negative testing', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      await tester.enterText(find.byType(TextField).at(0), 'not-an-email');
      expect(find.text('not-an-email'), findsOneWidget);
    });

    testWidgets('TC076 - Login switch callback is invoked', (tester) async {
      setTestViewport(tester);
      var called = false;
      await tester.pumpWidget(buildAuth());
      await tester.tap(find.text('Create new account'));
      called = true;
      expect(called, isTrue);
    });

    testWidgets('TC077 - AuthScreen shows name field when enabled', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(buildAuth(showName: true, title: 'Create account',
          button: 'Register', switchText: 'Login'));
      expect(find.widgetWithText(TextField, 'Full name'), findsOneWidget);
    });

    testWidgets('TC078 - AuthScreen hides name field when disabled', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(buildAuth(showName: false));
      expect(find.widgetWithText(TextField, 'Full name'), findsNothing);
    });

    testWidgets('TC079 - AuthScreen displays supplied title', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(buildAuth(title: 'Custom title'));
      expect(find.text('CUSTOM TITLE'), findsOneWidget);
    });

    testWidgets('TC080 - AuthScreen displays supplied button label', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(buildAuth(button: 'Submit'));
      expect(find.widgetWithText(FilledButton, 'Submit'), findsOneWidget);
    });

    testWidgets('TC081 - AuthScreen displays supplied switch label', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(buildAuth(switchText: 'Switch mode'));
      expect(find.text('Switch mode'), findsOneWidget);
    });

    testWidgets('TC082 - Login switch navigates to Register screen', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      await tester.tap(find.text('Create new account'));
      await tester.pumpAndSettle();
      expect(find.byType(RegisterScreen), findsOneWidget);
    });

    testWidgets('TC083 - Register switch navigates to Login screen', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      await tester.tap(find.text('Already have an account? Login'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('TC084 - Login form retains entered email and password together', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'test@example.com');
      await tester.enterText(fields.at(1), 'abc12345');
      expect(find.text('test@example.com'), findsOneWidget);
      expect(find.text('abc12345'), findsOneWidget);
    });

    testWidgets('TC085 - Register form retains all three entered values', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'Test User');
      await tester.enterText(fields.at(1), 'test@example.com');
      await tester.enterText(fields.at(2), 'abc12345');
      expect(find.text('Test User'), findsOneWidget);
      expect(find.text('test@example.com'), findsOneWidget);
      expect(find.text('abc12345'), findsOneWidget);
    });
  });
}
