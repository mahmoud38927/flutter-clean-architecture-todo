import 'package:go_router/go_router.dart';
import 'package:tasks_app/features/splash/presentation/splash_screen.dart';
import 'package:tasks_app/features/tasks/presentation/screens/tasks_screen.dart';

class AppRoutes {
  const AppRoutes._();

  static const splash = '/';
  static const tasks = '/tasks';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.tasks,
      builder: (context, state) => const TasksScreen(),
    ),
  ],
);
