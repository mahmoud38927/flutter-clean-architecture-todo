import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasks_app/features/tasks/domain/entities/task.dart';

import '../cubit/task_cubit.dart';
import '../screens/task_form_sheet.dart';
import 'due_label.dart';
import 'priority_meter.dart';

class TaskTile extends StatefulWidget {
  const TaskTile({super.key, required this.task});

  final TaskEntity task;

  @override
  State<TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends State<TaskTile> {
  bool _hovering = false;

  TaskEntity get task => widget.task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final colors = theme.colorScheme;
    final radius = BorderRadius.circular(12);

    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 8),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: colors.errorContainer,
          borderRadius: radius,
        ),
        child: Icon(Icons.delete_outline, color: colors.onErrorContainer),
      ),
      onDismissed: (_) {
        final cubit = context.read<TaskCubit>();
        cubit.deleteTask(task);

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: const Text('Task deleted'),
              action: SnackBarAction(
                label: 'UNDO',
                onPressed: cubit.restoreTask,
              ),
            ),
          );
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: Card(
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 8),
          color: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: colors.outlineVariant),
          ),
          child: InkWell(
            borderRadius: radius,
            onTap: () => showTaskForm(context, initial: task),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: task.isDone,
                      onChanged: (_) =>
                          context.read<TaskCubit>().toggleTask(task),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: text.titleMedium?.copyWith(
                            decoration: task.isDone
                                ? TextDecoration.lineThrough
                                : null,
                            color: task.isDone
                                ? colors.onSurfaceVariant
                                : colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            if (task.dueDate != null)
                              DueLabel(
                                dueDate: task.dueDate,
                                isDone: task.isDone,
                              )
                            else
                              Text(
                                'No date',
                                style: text.labelMedium?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            const SizedBox(width: 8),
                            PriorityMeter(priority: task.priority),
                          ],
                        ),
                        if (task.notes.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            task.notes,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: text.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  IgnorePointer(
                    ignoring: !_hovering,
                    child: AnimatedOpacity(
                      opacity: _hovering ? 1 : 0,
                      duration: const Duration(milliseconds: 120),
                      child: IconButton(
                        tooltip: 'Edit',
                        visualDensity: VisualDensity.compact,
                        iconSize: 18,
                        onPressed: () => showTaskForm(context, initial: task),
                        icon: Icon(
                          Icons.edit_outlined,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
