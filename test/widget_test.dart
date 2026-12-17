import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/main.dart';

void main() {
  testWidgets('Full todo flow: add, mark done, delete with Undo, and edit',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: TodoApp(),
      ),
    );

    expect(find.text('My Tasks'), findsOneWidget);
    expect(find.text('No tasks yet'), findsOneWidget);

    // 1. Add a task
    await tester.tap(find.byTooltip('Add task'));
    await tester.pumpAndSettle();

    expect(find.text('New Task'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title'),
      'Buy groceries',
    );
    await tester.tap(find.text('Add Task'));
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries'), findsOneWidget);

    // 2. Mark done
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
    expect(checkbox.value, isTrue);

    // 3. Delete with Undo
    await tester.tap(find.byTooltip('Delete task'));
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries'), findsNothing);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries'), findsOneWidget);

    // 4. Edit task
    await tester.tap(find.text('Buy groceries'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Task'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title'),
      'Buy groceries and fruit',
    );
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries and fruit'), findsOneWidget);
  });

  testWidgets('Theme toggle switches between light and dark mode',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: TodoApp(),
      ),
    );

    final initialTheme = Theme.of(
      tester.element(find.byType(Scaffold)),
    ).brightness;

    await tester.tap(find.byTooltip('Toggle theme'));
    await tester.pumpAndSettle();

    final updatedTheme = Theme.of(
      tester.element(find.byType(Scaffold)),
    ).brightness;

    expect(updatedTheme, isNot(equals(initialTheme)));
  });
}
