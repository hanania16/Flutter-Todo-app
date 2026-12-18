# Todo App

A simple two-screen Todo List application built with Flutter and Dart.

## Features

- View all todos with title, checkbox, optional due date, and note.
- Add new todos from the list screen or the empty state button.
- Edit existing todos using the same detail screen used for adding.
- Mark todos as completed or incomplete with a strikethrough title.
- Delete todos with an Undo snackbar that disappears after 5 seconds.
- Pick an optional due date using `showDatePicker`.
- Switch between light and dark themes.
- Animated fade and slide transitions between screens.
- Show "Todo not found" for an unknown todo ID.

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

I used AI as a learning and development assistant while working on this project. For example, I used its assistance to understand and implement parts of the Riverpod state management,and organize the GoRouter navigation between the two screens.

I also used AI to review parts of my code, understand errors, and improve the overall project structure.

**Justification:**

I treated AI as a support tool rather than relying on it to complete the entire project. It helped me understand unfamiliar Flutter concepts, explore different implementation approaches, and work through problems more efficiently.

## GitHub Repository

https://github.com/hanania16/Flutter-Todo-app.git

## Loom Recording

https://www.loom.com/share/3c134c857d094cb5914d6b6e29224c54
