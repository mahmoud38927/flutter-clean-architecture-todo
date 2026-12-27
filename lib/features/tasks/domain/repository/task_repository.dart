import 'package:fpdart/fpdart.dart';
import 'package:tasks_app/core/error/failures.dart';
import 'package:tasks_app/features/tasks/domain/entities/task.dart';

abstract interface class TaskRepository {
  Future<Either<Failure, List<TaskEntity>>> getTasks();
  Future<Either<Failure, Unit>> saveTask(TaskEntity task);
  Future<Either<Failure, Unit>> deleteTask(String id);
}
