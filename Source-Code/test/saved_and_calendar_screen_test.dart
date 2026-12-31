import 'package:caliva_app/models/heritage_event.dart';
import 'package:caliva_app/models/task_milestone.dart';
import 'package:caliva_app/provider/statements_provider.dart';
import 'package:caliva_app/screens/calendar_screen.dart';
import 'package:caliva_app/screens/saved_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  final sampleEvent = HeritageEvent(
    id: 'test-001',
    title: 'Sample Heritage Festival',
    date: DateTime(2026, 5, 15),
    region: 'Global',
    category: 'Festival',
    summary: 'A sample cultural event for widget testing.',
    history: 'Celebrated historically.',
    traditions: const ['Music', 'Food'],
  );

  final sampleTask = TaskMilestone(
    id: 'task-001',
    title: 'Prepare festival lantern',
    dueDate: DateTime(2026, 5, 15),
    eventName: 'Sample Heritage Festival',
    notes: 'Buy paper and glue',
  );

  testWidgets('SavedScreen removes bookmarked event immediately', (tester) async {
    final provider = StatementsProvider()..addBookmark(sampleEvent.id);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: MaterialApp(home: SavedScreen(events: [sampleEvent])),
      ),
    );

    expect(find.text('Sample Heritage Festival'), findsOneWidget);

    await tester.tap(find.byTooltip('Remove bookmark'));
    await tester.pumpAndSettle();

    expect(find.text('Sample Heritage Festival'), findsNothing);
    expect(find.text('No bookmarked events yet'), findsOneWidget);
  });

  testWidgets('CalendarScreen shows separate sections for events and tasks',
      (tester) async {
    final provider = StatementsProvider()..addTask(sampleTask);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: MaterialApp(
          home: CalendarScreen(
            events: [sampleEvent],
            initialDate: DateTime(2026, 5, 15),
          ),
        ),
      ),
    );

    expect(find.text('Cultural Events'), findsOneWidget);
    expect(find.text('User Tasks'), findsOneWidget);
    expect(find.text('Sample Heritage Festival'), findsOneWidget);
    expect(find.text('Prepare festival lantern'), findsOneWidget);
  });
}
