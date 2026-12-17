import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/task.dart';
import '../providers/task_provider.dart';
import '../providers/theme_provider.dart';

class TaskListScreen extends ConsumerWidget {
  const TaskListScreen({super.key});

  void _deleteWithUndo(BuildContext context, WidgetRef ref, Task task) {
    ref.read(taskProvider.notifier).deleteTask(task.id);

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 5),
          persist: false,
          content: Text('Deleted "${task.title}"'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              ref.read(taskProvider.notifier).restoreTask(task);
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider);
    final brightness = Theme.of(context).brightness;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todos'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            icon: Icon(
              brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              ref.read(themeModeProvider.notifier).toggleTheme(brightness);
            },
          ),
        ],
      ),
      body: tasks.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('No todos yet'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => context.push('/todo/new'),
                    child: const Text('Add your first todo'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Card(
                  color: task.isCompleted
                      ? colorScheme.surfaceContainerHighest
                      : null,
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    onTap: () => context.push('/todo/${task.id}'),
                    leading: Checkbox(
                      value: task.isCompleted,
                      onChanged: (_) {
                        ref.read(taskProvider.notifier).toggleTask(task.id);
                      },
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: task.dueDate == null
                        ? null
                        : Text('Due: ${_formatDate(task.dueDate!)}'),
                    trailing: IconButton(
                      tooltip: 'Delete todo',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _deleteWithUndo(context, ref, task),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/todo/new'),
        tooltip: 'Add todo',
        child: const Icon(Icons.add),
      ),
    );
  }
}

String _formatDate(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}
