class Task {
  final String id;
  final String title;
  final String note;
  final DateTime? dueDate;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    this.note = '',
    this.dueDate,
    this.isCompleted = false,
  });

  Task copyWith({
    String? title,
    String? note,
    DateTime? dueDate,
    bool? isCompleted,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      note: note ?? this.note,
      dueDate: dueDate ?? this.dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
