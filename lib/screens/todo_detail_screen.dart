import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/task.dart';
import '../providers/task_provider.dart';

String _formatDate(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}

class TodoDetailScreen extends ConsumerStatefulWidget {
  final String? todoId;

  const TodoDetailScreen({super.key, this.todoId});

  @override
  ConsumerState<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends ConsumerState<TodoDetailScreen> {
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime? _dueDate;
  Task? _existingTask;

  bool get _isEditing => widget.todoId != null;

  @override
  void initState() {
    super.initState();
    if (widget.todoId != null) {
      final tasks = ref.read(taskProvider);
      for (final task in tasks) {
        if (task.id == widget.todoId) {
          _existingTask = task;
          break;
        }
      }
      final task = _existingTask;
      if (task != null) {
        _titleController.text = task.title;
        _noteController.text = task.note;
        _dueDate = task.dueDate;
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  void _save() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      return;
    }

    final note = _noteController.text.trim();
    if (_existingTask != null) {
      ref
          .read(taskProvider.notifier)
          .editTask(
            _existingTask!.id,
            title: title,
            note: note,
            dueDate: _dueDate,
          );
    } else {
      ref
          .read(taskProvider.notifier)
          .addTask(title, note: note, dueDate: _dueDate);
    }
    context.pop();
  }

  void _delete() {
    ref.read(taskProvider.notifier).deleteTask(_existingTask!.id);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    if (_isEditing && _existingTask == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Todo')),
        body: const Center(child: Text('Todo not found')),
      );
    }

    final canSave = _titleController.text.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Todo' : 'New Todo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _titleController,
              autofocus: !_isEditing,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Note',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _dueDate == null
                        ? 'No due date'
                        : 'Due: ${_formatDate(_dueDate!)}',
                  ),
                ),
                TextButton(
                  onPressed: _pickDueDate,
                  child: const Text('Pick due date'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: canSave ? _save : null,
              child: const Text('Save'),
            ),
            if (_existingTask != null) ...[
              const SizedBox(height: 12),
              OutlinedButton(onPressed: _delete, child: const Text('Delete')),
            ],
          ],
        ),
      ),
    );
  }
}
