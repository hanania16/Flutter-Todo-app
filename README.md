# Todo App

A simple two-screen Todo List application built with Flutter and Dart.

## Features

- View all todos with title, checkbox, optional due date, and note.
- Add new todos from the list screen or the empty state button.
- Edit existing todos on the same detail screen used for adding.
- Mark todos as completed or incomplete with a strikethrough title.
- Delete todos with an Undo snackbar that disappears after 5 seconds.
- Pick an optional due date with `showDatePicker`.
- Switch between light and dark themes.
- Animated fade and slide transitions between screens.
- Show "Todo not found" for an unknown todo id.

## Technologies

- Flutter and Dart
- Riverpod for state management
- GoRouter for routing (`/`, `/todo/new`, `/todo/:id`)
- Material 3 theming

## Run the Application

```bash
flutter pub get
flutter run
```

## Run Tests

```bash
flutter test
```

## AI Usage

AI assistance was used to help write the Flutter code, organize the project into simple folders, and review the Riverpod and GoRouter usage.

**Justification:** AI helped speed up development and clarify implementation patterns. The generated suggestions were reviewed and tested to ensure they met the assignment requirements.

## Loom link

https://www.loom.com/share/9ad2ad21468a4e4cb5c636648b7bc6ca
