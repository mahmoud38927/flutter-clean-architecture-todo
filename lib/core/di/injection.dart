import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tasks_app/core/theme/hive_theme_repository.dart';
import 'package:tasks_app/core/theme/theme_cubit.dart';
import 'package:tasks_app/core/theme/theme_repository.dart';

import '../../features/tasks/data/datasource/local_data_source.dart';
import '../../features/tasks/data/repository/task_repository_impl.dart';
import '../../features/tasks/domain/repository/task_repository.dart';
import '../../features/tasks/domain/usecases/delete_task.dart';
import '../../features/tasks/domain/usecases/get_all_tasks.dart';
import '../../features/tasks/domain/usecases/save_task.dart';
import '../../features/tasks/domain/usecases/toggle_task.dart';
import '../../features/tasks/presentation/cubit/task_cubit.dart';

/// One instance for the whole app.
final locator = GetIt.instance;

/// Called once from main, after the Hive box is open.
Future<void> initDependencies(Box<dynamic> box) async {
  // External
  locator.registerSingleton<Box<dynamic>>(box);
  locator.registerLazySingleton<ThemeRepository>(
    () => HiveThemeRepository(locator<Box<dynamic>>()),
  );

  // Data
  locator.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSource(locator<Box<dynamic>>()),
  );
  locator.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(locator<TaskLocalDataSource>()),
  );

  // Domain
  locator.registerLazySingleton(() => GetTasks(locator<TaskRepository>()));
  locator.registerLazySingleton(() => SaveTask(locator<TaskRepository>()));
  locator.registerLazySingleton(() => DeleteTask(locator<TaskRepository>()));
  locator.registerLazySingleton(() => ToggleTask(locator<TaskRepository>()));

  // Presentation
  locator.registerFactory(
    () => TaskCubit(
      getTasks: locator<GetTasks>(),
      saveTask: locator<SaveTask>(),
      deleteTask: locator<DeleteTask>(),
      toggleTask: locator<ToggleTask>(),
    ),
  );
  locator.registerFactory(() => ThemeCubit(locator<ThemeRepository>()));
}
