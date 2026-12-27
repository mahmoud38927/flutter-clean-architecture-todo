import 'package:equatable/equatable.dart';
import 'package:tasks_app/features/tasks/domain/entities/task.dart';

import '../../domain/entities/task_filter.dart';

enum TaskStatus { loading, success, failure }

class TaskState extends Equatable {
  const TaskState({
    this.status = TaskStatus.loading,
    this.tasks = const <TaskEntity>[],
    this.filter = TaskFilter.all,
  });

  final TaskStatus status;
  final List<TaskEntity> tasks;
  final TaskFilter filter;

  List<TaskEntity> get visibleTasks => switch (filter) {
    TaskFilter.all => tasks,
    TaskFilter.active => tasks.where((t) => !t.isDone).toList(),
    TaskFilter.done => tasks.where((t) => t.isDone).toList(),
  };

  TaskState copyWith({
    TaskStatus? status,
    List<TaskEntity>? tasks,
    TaskFilter? filter,
  }) {
    return TaskState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
    );
  }

  @override
  List<Object?> get props => [status, tasks, filter];
}
