import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasks_app/features/tasks/presentation/screens/task_form_sheet.dart';
import 'package:tasks_app/features/tasks/presentation/widgets/task_tile.dart';
import 'package:tasks_app/core/theme/theme_cubit.dart';

import '../cubit/task_cubit.dart';
import '../cubit/task_state.dart';
import '../widgets/empty_tasks.dart';
import '../widgets/task_filter_bar.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final mode = context.watch<ThemeCubit>().state;
    final icon = switch (mode) {
      ThemeMode.system => Icons.brightness_auto,
      ThemeMode.light => Icons.light_mode_outlined,
      ThemeMode.dark => Icons.dark_mode_outlined,
    };

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Tasks', style: text.headlineLarge),
                  IconButton(
                    tooltip: switch (mode) {
                      ThemeMode.system => 'Switch to light theme',
                      ThemeMode.light => 'Switch to dark theme',
                      ThemeMode.dark => 'Follow system theme',
                    },
                    onPressed: () => context.read<ThemeCubit>().cycle(),
                    icon: Icon(icon),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              BlocBuilder<TaskCubit, TaskState>(
                buildWhen: (prev, next) => prev.tasks != next.tasks,
                builder: (context, state) {
                  final done = state.tasks.where((t) => t.isDone).length;
                  return Text(
                    state.tasks.isEmpty
                        ? 'Nothing yet'
                        : '$done of ${state.tasks.length} done',
                    style: text.labelMedium,
                  );
                },
              ),
              const SizedBox(height: 16),
              const TaskFilterBar(),
              const SizedBox(height: 8),
              const Expanded(child: _TaskList()),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showTaskForm(context),
        icon: const Icon(Icons.add),
        label: const Text('New task'),
      ),
    );
  }
}

class _TaskList extends StatelessWidget {
  const _TaskList();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {
        if (state.status == TaskStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == TaskStatus.failure) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Something went wrong'),
                TextButton(
                  onPressed: () => context.read<TaskCubit>().loadTasks(),
                  child: const Text('Try again'),
                ),
              ],
            ),
          );
        }

        final tasks = state.visibleTasks;

        if (tasks.isEmpty) {
          return const EmptyTasks();
        }

        return ListView.separated(
          itemCount: tasks.length,
          separatorBuilder: (context, index) => const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 2.5),
            child: Divider(),
          ),
          itemBuilder: (context, index) {
            final task = tasks[index];
            return TaskTile(task: task);
          },
        );
      },
    );
  }
}
