import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks_app/core/di/injection.dart';
import 'package:tasks_app/core/router/app_router.dart';
import 'package:tasks_app/core/theme/app_theme.dart';
import 'package:tasks_app/core/theme/theme_cubit.dart';
import 'package:tasks_app/features/tasks/presentation/cubit/task_cubit.dart';

import 'core/constants/app_constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final box = await Hive.openBox(AppConstants.tasksBox);
  if (!box.containsKey(AppConstants.schemaKey)) {
    await box.put(AppConstants.schemaKey, 1);
  }
  await initDependencies(box);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => locator<TaskCubit>()..loadTasks()),
        BlocProvider(create: (context) => locator<ThemeCubit>()..loadTheme()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) => MaterialApp.router(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: mode,
          title: 'tickd',
          debugShowCheckedModeBanner: false,
          routerConfig: appRouter,
        ),
      ),
    );
  }
}
