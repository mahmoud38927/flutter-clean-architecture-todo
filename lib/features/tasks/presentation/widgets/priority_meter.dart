import 'package:material_ui/material_ui.dart';

import '../../domain/entities/task_priority.dart';

class PriorityMeter extends StatelessWidget {
  const PriorityMeter({super.key, required this.priority});

  final TaskPriority priority;

  static const _heights = <double>[5, 8, 11];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(_heights.length, (i) {
        return Padding(
          padding: EdgeInsets.only(right: i == _heights.length - 1 ? 0 : 2.5),
          child: Container(
            width: 4,
            height: _heights[i],
            decoration: BoxDecoration(
              color: i < priority.meterLevel
                  ? colors.primary
                  : colors.outlineVariant,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        );
      }),
    );
  }
}
