import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handle_task_app_new/features/tasks/domain/entities/task.dart';
import 'package:handle_task_app_new/features/tasks/presentation/widgets/task_list_item.dart';

void main() {
  late Task testTask;

  setUp(() {
    testTask = Task(
      id: 1,
      title: 'Test Task',
      description: 'This is a test description',
      completed: false,
      createdAt: DateTime.now(),
    );
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: Scaffold(
        body: TaskListItem(
          task: testTask,
          onTap: () {},
          onToggleComplete: () {},
        ),
      ),
    );
  }

  group('TaskListItem Widget', () {
    testWidgets('should display task title and description', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Test Task'), findsOneWidget);
      expect(find.text('This is a test description'), findsOneWidget);
    });

    testWidgets('should show checkbox unchecked for incomplete task', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Find the custom checkbox container
      final checkboxContainer = find.byType(AnimatedContainer);
      expect(checkboxContainer, findsOneWidget);
      
      // Verify no check icon is present (unchecked state)
      expect(find.byIcon(Icons.check_rounded), findsNothing);
    });

    testWidgets('should show checkbox checked for completed task', (WidgetTester tester) async {
      testTask = testTask.copyWith(completed: true);
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: TaskListItem(
            task: testTask,
            onTap: () {},
            onToggleComplete: () {},
          ),
        ),
      ));

      // Find the custom checkbox container
      final checkboxContainer = find.byType(AnimatedContainer);
      expect(checkboxContainer, findsOneWidget);
      
      // Verify check icon is present (checked state)
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    });

    testWidgets('should call onTap when list tile is tapped', (WidgetTester tester) async {
      bool wasTapped = false;
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: TaskListItem(
            task: testTask,
            onTap: () => wasTapped = true,
            onToggleComplete: () {},
          ),
        ),
      ));

      await tester.tap(find.byType(InkWell));
      expect(wasTapped, true);
    });

    testWidgets('should call onToggleComplete when checkbox is tapped', (WidgetTester tester) async {
      bool wasToggled = false;
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: TaskListItem(
            task: testTask,
            onTap: () {},
            onToggleComplete: () => wasToggled = true,
          ),
        ),
      ));

      // Find and tap the AnimatedContainer (checkbox area)
      final checkboxFinder = find.byType(AnimatedContainer);
      await tester.tap(checkboxFinder);
      expect(wasToggled, true);
    });
  });
}