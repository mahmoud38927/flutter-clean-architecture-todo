import 'package:fpdart/fpdart.dart';
import 'package:tasks_app/core/error/failures.dart';
import 'package:tasks_app/features/tasks/domain/repository/task_repository.dart';

class DeleteTask {
  final TaskRepository _repository;
  DeleteTask(this._repository);

  Future<Either<Failure, Unit>> call(String id) async {
    return await _repository.deleteTask(id);
  }
}
