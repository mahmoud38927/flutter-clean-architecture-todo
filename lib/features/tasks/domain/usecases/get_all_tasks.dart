import 'package:fpdart/fpdart.dart';
import 'package:tasks_app/core/error/failures.dart';
import 'package:tasks_app/features/tasks/domain/entities/task.dart';
import 'package:tasks_app/features/tasks/domain/repository/task_repository.dart';

class GetTasks {
  final TaskRepository _repository;

  GetTasks(this._repository);

  Future<Either<Failure, List<TaskEntity>>> call() async {
    return await _repository.getTasks();
  }
}
