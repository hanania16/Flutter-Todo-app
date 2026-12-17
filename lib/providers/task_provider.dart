import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task.dart';

class TaskNotifier extends Notifier<List<Task>> {
  @override
  List<Task> build() => [];

  void addTask(String title, {String note = '', DateTime? dueDate}) {
    state = [
      ...state,
      Task(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        note: note,
        dueDate: dueDate,
      ),
    ];
  }

  void editTask(
    String id, {
    required String title,
    required String note,
    DateTime? dueDate,
  }) {
    state = [
      for (final task in state)
        if (task.id == id)
          Task(
            id: task.id,
            title: title,
            note: note,
            dueDate: dueDate,
            isCompleted: task.isCompleted,
          )
        else
          task,
    ];
  }

  void toggleTask(String id) {
    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(isCompleted: !task.isCompleted)
        else
          task,
    ];
  }

  void deleteTask(String id) {
    state = state.where((task) => task.id != id).toList();
  }

  void restoreTask(Task task) {
    if (!state.any((existing) => existing.id == task.id)) {
      state = [...state, task];
    }
  }
}

final taskProvider = NotifierProvider<TaskNotifier, List<Task>>(
  TaskNotifier.new,
);
