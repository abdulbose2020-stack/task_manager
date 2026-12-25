import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:task_manager/main.dart';

void main() {
  Future<void> pumpTaskManager(WidgetTester tester) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.view.setPhysicalSize(const Size(800, 1200));
    await tester.view.setDevicePixelRatio(1);
    await tester.pumpWidget(const MyApp());
  }

  Future<void> addTask(WidgetTester tester, String task) async {
    await tester.enterText(find.byType(TextField), task);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add Task'));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the task manager and an empty task list', (tester) async {
    await pumpTaskManager(tester);

    expect(find.text('My Task Manager'), findsOneWidget);
    expect(find.text('My Tasks'), findsOneWidget);
    expect(find.text('Enter a new task'), findsOneWidget);
    expect(find.byType(Checkbox), findsNothing);
  });

  testWidgets('adds a task and clears the input field', (tester) async {
    await pumpTaskManager(tester);

    await addTask(tester, 'Prepare project report');

    expect(find.text('Prepare project report'), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
    expect(find.byType(Checkbox), findsOneWidget);
  });

  testWidgets('marks a task as completed and displays strikethrough', (tester) async {
    await pumpTaskManager(tester);
    await addTask(tester, 'Review pull request');

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    final taskText = tester.widget<Text>(find.text('Review pull request'));
    expect(taskText.style?.decoration, TextDecoration.lineThrough);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
  });

  testWidgets('deletes a task from the list', (tester) async {
    await pumpTaskManager(tester);
    await addTask(tester, 'Remove after completion');

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();

    expect(find.text('Remove after completion'), findsNothing);
    expect(find.byType(Checkbox), findsNothing);
  });

  testWidgets('keeps completion state aligned when deleting another task', (tester) async {
    await pumpTaskManager(tester);
    await addTask(tester, 'Completed task');
    await addTask(tester, 'Pending task');

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();

    expect(find.text('Completed task'), findsNothing);
    expect(find.text('Pending task'), findsOneWidget);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
  });
}
