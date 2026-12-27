import 'package:tasks_app/features/tasks/domain/entities/task.dart';

import '../../domain/entities/task_priority.dart';

class TaskModel extends TaskEntity {
  const TaskModel({
    required super.id,
    required super.title,
    super.notes,
    super.dueDate,
    super.priority,
    super.isDone,
    required super.createdAt,
  });

  factory TaskModel.fromEntity(TaskEntity task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      notes: task.notes,
      dueDate: task.dueDate,
      priority: task.priority,
      isDone: task.isDone,
      createdAt: task.createdAt,
    );
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'] as String,
      title: map['title'] as String? ?? '',
      notes: map['notes'] as String? ?? '',
      dueDate: map['due_date'] == null
          ? null
          : DateTime.tryParse(map['due_date'] as String),
      priority: TaskPriority.fromName(map['priority'] as String?),
      isDone: map['is_done'] as bool? ?? false,
      createdAt:
          DateTime.tryParse(map['created_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'notes': notes,
      'due_date': dueDate?.toIso8601String(),
      'priority': priority.name,
      'is_done': isDone,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
