import 'package:caliva_app/models/task_milestone.dart';
import 'package:caliva_app/provider/statements_provider.dart';
import 'package:caliva_app/screens/my_plan_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('MyPlanScreen shows progress summary and toggles completion',
      (tester) async {
    final task = TaskMilestone(
      id: 'plan-001',
      title: 'Prepare cultural exhibit',
      dueDate: DateTime(2026, 6, 1),
      eventName: 'Summer Heritage Day',
      notes: 'Print posters',
    );
    final provider = StatementsProvider()..addTask(task);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: const MaterialApp(home: MyPlanScreen()),
      ),
    );

    expect(find.text('My Plan Progress'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);
    expect(find.text('Prepare cultural exhibit'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    expect(find.text('100%'), findsOneWidget);
  });

  testWidgets('MyPlanScreen supports swipe to delete with Undo', (tester) async {
    final task = TaskMilestone(
      id: 'plan-002',
      title: 'Order traditional snacks',
      dueDate: DateTime(2026, 6, 2),
      eventName: 'Summer Heritage Day',
      notes: '',
    );
    final provider = StatementsProvider()..addTask(task);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: const MaterialApp(home: MyPlanScreen()),
      ),
    );

    await tester.drag(find.text('Order traditional snacks'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Order traditional snacks'), findsNothing);
    expect(find.text('UNDO'), findsOneWidget);

    await tester.tap(find.text('UNDO'));
    await tester.pumpAndSettle();

    expect(find.text('Order traditional snacks'), findsOneWidget);
  });
}
