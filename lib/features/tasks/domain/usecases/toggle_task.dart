import 'package:fpdart/fpdart.dart';
import 'package:tasks_app/core/error/failures.dart';
import 'package:tasks_app/features/tasks/domain/entities/task.dart';
import 'package:tasks_app/features/tasks/domain/repository/task_repository.dart';

class ToggleTask {
  final TaskRepository _repository;

  ToggleTask(this._repository);

  Future<Either<Failure, Unit>> call(TaskEntity task) async {
    return await _repository.saveTask(task.copyWith(isDone: !task.isDone));
  }
}
