import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasks_app/features/tasks/presentation/cubit/task_cubit.dart';

import '../../domain/entities/task_filter.dart';

class TaskFilterBar extends StatelessWidget {
  const TaskFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final selected = context.watch<TaskCubit>().state.filter;

    return Row(
      children: [
        for (final filter in TaskFilter.values)
          Padding(
            padding: EdgeInsets.only(
              right: filter == TaskFilter.values.last ? 0 : 8,
            ),
            child: ChoiceChip(
              label: Text(filter.label),
              selected: selected == filter,
              showCheckmark: false,
              onSelected: (_) => context.read<TaskCubit>().setFilter(filter),
              shape: const StadiumBorder(),
              side: BorderSide(
                color: selected == filter
                    ? Colors.transparent
                    : colors.outlineVariant,
              ),
              backgroundColor: Colors.transparent,
              selectedColor: colors.secondaryContainer,
              labelStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: selected == filter
                    ? colors.onSecondaryContainer
                    : colors.onSurfaceVariant,
              ),
              labelPadding: const EdgeInsets.symmetric(horizontal: 4),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
          ),
      ],
    );
  }
}
