import 'package:fpdart/fpdart.dart';
import 'package:tasks_app/core/error/failures.dart';
import 'package:tasks_app/features/tasks/data/datasource/local_data_source.dart';
import 'package:tasks_app/features/tasks/data/models/task_model.dart';
import 'package:tasks_app/features/tasks/domain/entities/task.dart';
import 'package:tasks_app/features/tasks/domain/repository/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource _localDataSource;

  TaskRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, Unit>> deleteTask(String id) async {
    try {
      await _localDataSource.delete(id);
      return const Right(unit);
    } catch (e) {
      return const Left(StorageFailure('Could not delete that task'));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasks() async {
    try {
      final tasks = _localDataSource
          .readAll()
          .map<TaskEntity>(TaskModel.fromMap)
          .toList();
      return Right(tasks);
    } catch (e) {
      return const Left(StorageFailure('Could not read your tasks'));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveTask(TaskEntity task) async {
    try {
      await _localDataSource.write(task);
      return const Right(unit);
    } catch (e) {
      return const Left(StorageFailure('Could not save your task'));
    }
  }
}
