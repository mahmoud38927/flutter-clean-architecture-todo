import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasks_app/features/tasks/domain/entities/task.dart';
import 'package:tasks_app/features/tasks/domain/usecases/get_all_tasks.dart';

import '../../domain/entities/task_filter.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/save_task.dart';
import '../../domain/usecases/toggle_task.dart';
import 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit({
    required this._getTasks,
    required this._saveTask,
    required this._deleteTask,
    required this._toggleTask,
  }) : super(const TaskState());

  final GetTasks _getTasks;
  final SaveTask _saveTask;
  final DeleteTask _deleteTask;
  final ToggleTask _toggleTask;

  TaskEntity? _lastDeleted;

  Future<void> loadTasks() async {
    emit(state.copyWith(status: TaskStatus.loading));
    final result = await _getTasks();
    result.fold(
      (failure) => emit(state.copyWith(status: TaskStatus.failure)),
      (tasks) => emit(state.copyWith(status: TaskStatus.success, tasks: tasks)),
    );
  }

  void setFilter(TaskFilter filter) => emit(state.copyWith(filter: filter));

  Future<void> saveTask(TaskEntity task) async {
    final result = await _saveTask(task);
    result.fold(
      (failure) => emit(state.copyWith(status: TaskStatus.failure)),
      (_) => loadTasks(),
    );
  }

  Future<void> toggleTask(TaskEntity task) async {
    final result = await _toggleTask(task);
    result.fold((failure) {
      emit(state.copyWith(status: TaskStatus.failure));
    }, (_) => loadTasks());
  }

  Future<void> deleteTask(TaskEntity task) async {
    _lastDeleted = task;
    final result = await _deleteTask(task.id);
    result.fold(
      (failure) => emit(state.copyWith(status: TaskStatus.failure)),
      (_) => loadTasks(),
    );
  }

  Future<void> restoreTask() async {
    final task = _lastDeleted;
    if (task == null) return;
    _lastDeleted = null;
    await saveTask(task);
  }
}
