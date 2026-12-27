import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class DueLabel extends StatelessWidget {
  const DueLabel({super.key, required this.dueDate, this.isDone = false});

  final DateTime? dueDate;
  final bool isDone;

  @override
  Widget build(BuildContext context) {
    final date = dueDate;
    if (date == null) return const SizedBox.shrink();

    final colors = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final overdue =
        !isDone && DateUtils.dateOnly(date).isBefore(DateUtils.dateOnly(now));
    final today = DateUtils.isSameDay(date, now);

    final color = isDone
        ? colors.onSurfaceVariant
        : overdue
        ? colors.error
        : today
        ? colors.primary
        : colors.onSurfaceVariant;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (overdue) ...[
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: colors.error,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
        ],
        Text(
          _label(date),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
        ),
      ],
    );
  }

  String _label(DateTime date) {
    final now = DateTime.now();
    final day = DateUtils.dateOnly(date);
    final diff = day.difference(DateUtils.dateOnly(now)).inDays;

    final hasTime = date.hour != 0 || date.minute != 0;
    final time = hasTime ? ', ${DateFormat.jm().format(date)}' : '';

    if (diff == 0) return 'Today$time';
    if (diff == 1) return 'Tomorrow$time';
    if (diff == -1) return 'Yesterday$time';
    if (diff < -1 && diff >= -6) return '${-diff} days ago';
    if (diff > 1 && diff <= 6) return '${DateFormat.E().format(date)}$time';

    return '${DateFormat.d().format(date)} ${DateFormat.MMM().format(date)}';
  }
}
