import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/main.dart';
import 'package:todo_app/router/app_router.dart';

void main() {
  testWidgets('Full todo flow: add, edit, mark done, delete and undo', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: TodoApp()));

    expect(find.text('My Todos'), findsOneWidget);
    expect(find.text('No todos yet'), findsOneWidget);
    expect(find.text('Add your first todo'), findsOneWidget);

    await tester.tap(find.text('Add your first todo'));
    await tester.pumpAndSettle();
    expect(find.text('New Todo'), findsOneWidget);

    // Save is disabled when title is empty.
    final saveButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Save'),
    );
    expect(saveButton.onPressed, isNull);

    await tester.enterText(
      find.widgetWithText(TextField, 'Title'),
      'Buy groceries',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Note'),
      'Milk and bread',
    );
    await tester.pump();

    await tester.tap(find.text('Pick due date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries'), findsOneWidget);
    expect(find.textContaining('Due:'), findsOneWidget);

    // Mark done.
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
    expect(checkbox.value, isTrue);

    // Edit existing todo.
    await tester.tap(find.text('Buy groceries'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Todo'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Title'),
      'Buy groceries and fruit',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries and fruit'), findsOneWidget);

    // Delete with Undo.
    await tester.tap(find.byTooltip('Delete todo'));
    await tester.pumpAndSettle();
    expect(find.text('Buy groceries and fruit'), findsNothing);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Buy groceries and fruit'), findsOneWidget);
  });

  testWidgets('Unknown todo id shows not found', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: TodoApp()));

    appRouter.go('/todo/missing-id');
    await tester.pumpAndSettle();

    expect(find.text('Todo not found'), findsOneWidget);

    appRouter.go('/');
    await tester.pumpAndSettle();
  });

  testWidgets('Theme toggle switches between light and dark mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: TodoApp()));

    final initialTheme = Theme.of(tester.element(find.byType(Scaffold)))
        .brightness;

    await tester.tap(find.byTooltip('Toggle theme'));
    await tester.pumpAndSettle();

    final updatedTheme = Theme.of(tester.element(find.byType(Scaffold)))
        .brightness;

    expect(updatedTheme, isNot(equals(initialTheme)));
  });
}
