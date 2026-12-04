import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import 'priority_dot.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;

  const TaskTile({super.key, required this.task, this.onTap});

  IconData _statusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return Icons.radio_button_unchecked;
      case TaskStatus.inProgress:
        return Icons.timelapse;
      case TaskStatus.done:
        return Icons.check_circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd/MM/yyyy').format(task.dueDate);
    final isDone = task.status == TaskStatus.done;
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      onTap: onTap,
      leading: PriorityDot(task: task, radius: 8),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(
        '${task.status.label} · échéance $dateStr',
        style: TextStyle(
          color: task.isOverdue ? colors.error : colors.outline,
        ),
      ),
      trailing: IconButton(
        tooltip: 'Changer le statut',
        icon: Icon(
          _statusIcon(task.status),
          color: isDone ? Colors.green : null,
        ),
        onPressed: () => context.read<TaskProvider>().changeStatus(task),
      ),
    );
  }
}
