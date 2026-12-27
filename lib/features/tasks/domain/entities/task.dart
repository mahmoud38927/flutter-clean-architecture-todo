import 'package:equatable/equatable.dart';

import 'task_priority.dart';

class TaskEntity extends Equatable {
  const TaskEntity({
    required this.id,
    required this.title,
    this.notes = '',
    this.dueDate,
    this.priority = TaskPriority.medium,
    this.isDone = false,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String notes;
  final DateTime? dueDate;
  final TaskPriority priority;
  final bool isDone;
  final DateTime createdAt;

  TaskEntity copyWith({
    String? id,
    String? title,
    String? notes,
    DateTime? dueDate,
    bool clearDueDate = false,
    TaskPriority? priority,
    bool? isDone,
    DateTime? createdAt,
  }) {
    return TaskEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      priority: priority ?? this.priority,
      isDone: isDone ?? this.isDone,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    notes,
    dueDate,
    priority,
    isDone,
    createdAt,
  ];
}
