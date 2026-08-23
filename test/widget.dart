
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carbon_tracker_full/core/colors.dart';
import 'package:carbon_tracker_full/widgets/app_shell.dart';
import 'package:carbon_tracker_full/widgets/category_icon.dart';
import 'package:carbon_tracker_full/widgets/chips.dart';
import 'package:carbon_tracker_full/widgets/donut_total.dart';
import 'package:carbon_tracker_full/widgets/earth_badge.dart';
import 'package:carbon_tracker_full/widgets/field.dart';
import 'package:carbon_tracker_full/widgets/header.dart';
import 'package:carbon_tracker_full/widgets/pill.dart';
import 'package:carbon_tracker_full/widgets/small_caps.dart';
import 'package:carbon_tracker_full/widgets/square_button.dart';
import 'package:carbon_tracker_full/widgets/transaction_tile.dart';
import 'package:carbon_tracker_full/painters/bar_graph_painter.dart';
import 'package:carbon_tracker_full/painters/donut_painter.dart';
import 'package:carbon_tracker_full/painters/line_graph_painter.dart';

void setTestViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

Widget material(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('Reusable Widget and Component Test Suite', () {
    testWidgets('TC041 - Header displays supplied title', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const Header(title: 'TEST HEADER')));
      expect(find.text('TEST HEADER'), findsOneWidget);
    });

    testWidgets('TC042 - Header contains notification icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const Header(title: 'HEADER')));
      expect(find.byIcon(Icons.notifications_none), findsOneWidget);
    });

    testWidgets('TC043 - Header contains profile icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const Header(title: 'HEADER')));
      expect(find.byIcon(Icons.person_pin), findsOneWidget);
    });

    testWidgets('TC044 - SmallCaps displays supplied text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const SmallCaps('EMISSIONS')));
      expect(find.text('EMISSIONS'), findsOneWidget);
    });

    testWidgets('TC045 - CategoryChip displays text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const CategoryChip(text: 'Food')));
      expect(find.text('Food'), findsOneWidget);
    });

    testWidgets('TC046 - CategoryChip has fixed size', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const CategoryChip(text: 'Food')));
      final container = tester.widget<Container>(find.descendant(
        of: find.byType(CategoryChip),
        matching: find.byType(Container),
      ).first);
      expect(container.constraints?.maxWidth, anyOf(isNull, 62));
    });

    testWidgets('TC047 - CategoryIcon renders icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const CategoryIcon(icon: Icons.directions_car, color: AppColors.grey),
      ));
      expect(find.byIcon(Icons.directions_car), findsOneWidget);
    });

    testWidgets('TC048 - CategoryIcon renders CircleAvatar', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const CategoryIcon(icon: Icons.eco, color: AppColors.green),
      ));
      expect(find.byType(CircleAvatar), findsOneWidget);
    });

    testWidgets('TC049 - EarthBadge renders at requested size', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const EarthBadge(size: 80)));
      final box = tester.renderObject<RenderBox>(find.byType(EarthBadge));
      expect(box.size.width, 80);
      expect(box.size.height, 80);
    });

    testWidgets('TC050 - EarthBadge accepts small boundary size', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const EarthBadge(size: 1)));
      expect(find.byType(EarthBadge), findsOneWidget);
    });

    testWidgets('TC051 - EarthBadge accepts large boundary size', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const EarthBadge(size: 500)));
      expect(find.byType(EarthBadge), findsOneWidget);
    });

    testWidgets('TC052 - Pill displays supplied text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const Pill(text: '10% FROM LAST MONTH', color: AppColors.green),
      ));
      expect(find.text('10% FROM LAST MONTH'), findsOneWidget);
    });

    testWidgets('TC053 - Pill renders with white colour option', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const Pill(text: 'WHITE', color: Colors.white),
      ));
      expect(find.text('WHITE'), findsOneWidget);
    });

    testWidgets('TC054 - Tall Pill renders', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const Pill(text: 'TALL', color: AppColors.blue, tall: true),
      ));
      expect(find.text('TALL'), findsOneWidget);
    });

    testWidgets('TC055 - AppField displays label', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const AppField(label: 'Test field', icon: Icons.edit),
      ));
      expect(find.widgetWithText(TextField, 'Test field'), findsOneWidget);
    });

    testWidgets('TC056 - AppField displays prefix icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const AppField(label: 'Test field', icon: Icons.email),
      ));
      expect(find.byIcon(Icons.email), findsOneWidget);
    });

    testWidgets('TC057 - AppField can obscure password', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const AppField(label: 'Password', icon: Icons.lock, obscure: true),
      ));
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.obscureText, isTrue);
    });

    testWidgets('TC058 - AppField can display normal text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const AppField(label: 'Name', icon: Icons.person),
      ));
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.obscureText, isFalse);
    });

    testWidgets('TC059 - AppField accepts text', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const AppField(label: 'Name', icon: Icons.person),
      ));
      await tester.enterText(find.byType(TextField), 'Carbon User');
      expect(find.text('Carbon User'), findsOneWidget);
    });

    testWidgets('TC060 - SquareButton renders supplied icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const SquareButton(icon: Icons.chevron_left),
      ));
      expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    });

    testWidgets('TC061 - SquareButton renders right icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const SquareButton(icon: Icons.chevron_right),
      ));
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('TC062 - TransactionTile displays title', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const TransactionTile(
          icon: Icons.directions_car,
          color: AppColors.grey,
          title: 'UBER',
          sub: 'Transport',
          kg: '2.5 KG CO₂',
          money: '5 KM',
        ),
      ));
      expect(find.text('UBER'), findsOneWidget);
    });

    testWidgets('TC063 - TransactionTile displays category', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const TransactionTile(
          icon: Icons.eco,
          color: AppColors.green,
          title: 'ACTIVITY',
          sub: 'Energy',
          kg: '1.0 KG CO₂',
          money: '2 KG',
        ),
      ));
      expect(find.text('Energy'), findsOneWidget);
    });

    testWidgets('TC064 - TransactionTile displays carbon value', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const TransactionTile(
          icon: Icons.eco,
          color: AppColors.green,
          title: 'ACTIVITY',
          sub: 'Energy',
          kg: '12.4 KG CO₂',
          money: '3 KG',
        ),
      ));
      expect(find.text('12.4 KG CO₂'), findsOneWidget);
    });

    testWidgets('TC065 - TransactionTile displays amount', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const TransactionTile(
          icon: Icons.eco,
          color: AppColors.green,
          title: 'ACTIVITY',
          sub: 'Energy',
          kg: '12.4 KG CO₂',
          money: '3 KG',
        ),
      ));
      expect(find.text('3 KG'), findsOneWidget);
    });

    testWidgets('TC066 - TransactionTile displays optional tip', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const TransactionTile(
          icon: Icons.eco,
          color: AppColors.green,
          title: 'ACTIVITY',
          sub: 'Energy',
          kg: '1 KG CO₂',
          money: '1 KG',
          tip: 'Use less electricity',
        ),
      ));
      expect(find.text('Use less electricity'), findsOneWidget);
    });

    testWidgets('TC067 - TransactionTile hides absent tip', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const TransactionTile(
          icon: Icons.eco,
          color: AppColors.green,
          title: 'ACTIVITY',
          sub: 'Energy',
          kg: '1 KG CO₂',
          money: '1 KG',
        ),
      ));
      expect(find.text('Use less electricity'), findsNothing);
    });

    testWidgets('TC068 - DonutTotal displays empty-state message', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        DonutTotal(
          data: const {},
          iconBuilder: (_) => Icons.eco,
          colorBuilder: (_) => Colors.green,
        ),
      ));
      expect(find.text('No data for this month'), findsOneWidget);
    });

    testWidgets('TC069 - DonutTotal displays one category', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        DonutTotal(
          data: const {'Transport': 10.0},
          iconBuilder: (_) => Icons.directions_car,
          colorBuilder: (_) => Colors.grey,
        ),
      ));
      expect(find.text('Transport'), findsOneWidget);
      expect(find.text('10.0 KG'), findsOneWidget);
    });

    testWidgets('TC070 - DonutTotal displays multiple categories', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        DonutTotal(
          data: const {'Transport': 10.0, 'Energy': 5.5},
          iconBuilder: (name) => name == 'Energy' ? Icons.bolt : Icons.directions_car,
          colorBuilder: (_) => Colors.green,
        ),
      ));
      expect(find.text('Transport'), findsOneWidget);
      expect(find.text('Energy'), findsOneWidget);
    });

    testWidgets('TC071 - DonutTotal formats decimal values to one place', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        DonutTotal(
          data: const {'Energy': 5.55},
          iconBuilder: (_) => Icons.bolt,
          colorBuilder: (_) => Colors.yellow,
        ),
      ));
      expect(find.text('5.6 KG'), findsOneWidget);
    });

    testWidgets('TC072 - DonutTotal handles zero value', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        DonutTotal(
          data: const {'Waste': 0.0},
          iconBuilder: (_) => Icons.delete,
          colorBuilder: (_) => Colors.green,
        ),
      ));
      expect(find.text('0.0 KG'), findsOneWidget);
    });

    testWidgets('TC073 - DonutTotal invokes icon builder', (tester) async {
      setTestViewport(tester);
      var called = false;
      await tester.pumpWidget(material(
        DonutTotal(
          data: const {'Transport': 2.0},
          iconBuilder: (_) {
            called = true;
            return Icons.directions_car;
          },
          colorBuilder: (_) => Colors.grey,
        ),
      ));
      expect(called, isTrue);
    });

    testWidgets('TC074 - DonutTotal invokes colour builder', (tester) async {
      setTestViewport(tester);
      var called = false;
      await tester.pumpWidget(material(
        DonutTotal(
          data: const {'Energy': 2.0},
          iconBuilder: (_) => Icons.bolt,
          colorBuilder: (_) {
            called = true;
            return Colors.yellow;
          },
        ),
      ));
      expect(called, isTrue);
    });

    testWidgets('TC075 - BarGraphPainter can be used by CustomPaint', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        SizedBox(width: 300, height: 200,
          child: CustomPaint(painter: BarGraphPainter([1, 2, 3, 4])),
        ),
      ));
      expect(find.byType(CustomPaint), findsOneWidget);
    });

    testWidgets('TC086 - LineGraphPainter can be used by CustomPaint', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        SizedBox(width: 300, height: 200, child: CustomPaint(painter: LineGraphPainter())),
      ));
      expect(find.byType(CustomPaint), findsOneWidget);
    });

    testWidgets('TC087 - DonutPainter can be used by CustomPaint', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        SizedBox(width: 300, height: 200,
          child: CustomPaint(painter: DonutPainter()),
        ),
      ));
      expect(find.byType(CustomPaint), findsOneWidget);
    });

    testWidgets('TC088 - AppShell renders child content', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const AppShell(child: Text('Shell content'))));
      expect(find.text('Shell content'), findsOneWidget);
    });

    testWidgets('TC089 - AppShell accepts empty-size child', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(const AppShell(child: SizedBox())));
      expect(find.byType(AppShell), findsOneWidget);
    });

    testWidgets('TC090 - CategoryIcon supports transport icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const CategoryIcon(icon: Icons.directions_car, color: AppColors.grey),
      ));
      expect(find.byIcon(Icons.directions_car), findsOneWidget);
    });

    testWidgets('TC091 - CategoryIcon supports food icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const CategoryIcon(icon: Icons.restaurant, color: AppColors.orange),
      ));
      expect(find.byIcon(Icons.restaurant), findsOneWidget);
    });

    testWidgets('TC092 - CategoryIcon supports shopping icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const CategoryIcon(icon: Icons.shopping_bag, color: AppColors.purple),
      ));
      expect(find.byIcon(Icons.shopping_bag), findsOneWidget);
    });

    testWidgets('TC093 - CategoryIcon supports energy icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const CategoryIcon(icon: Icons.bolt, color: AppColors.yellow),
      ));
      expect(find.byIcon(Icons.bolt), findsOneWidget);
    });

    testWidgets('TC094 - CategoryIcon supports waste icon', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const CategoryIcon(icon: Icons.delete, color: AppColors.green),
      ));
      expect(find.byIcon(Icons.delete), findsOneWidget);
    });

    testWidgets('TC095 - TransactionTile supports long activity title', (tester) async {
      setTestViewport(tester);
      await tester.pumpWidget(material(
        const TransactionTile(
          icon: Icons.eco,
          color: AppColors.green,
          title: 'A VERY LONG CARBON ACTIVITY NAME FOR TESTING',
          sub: 'Transport',
          kg: '99.9 KG CO₂',
          money: '100 KG',
        ),
      ));
      expect(find.textContaining('A VERY LONG'), findsOneWidget);
    });

  });
}
