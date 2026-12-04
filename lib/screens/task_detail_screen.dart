import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../app_routes.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../widgets/priority_dot.dart';

class TaskDetailScreen extends StatelessWidget {
  final String taskId;

  const TaskDetailScreen({super.key, required this.taskId});

  Future<void> _confirmDelete(BuildContext context, Task task) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer la tâche ?'),
        content: Text('Voulez-vous vraiment supprimer « ${task.title} » ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    await context.read<TaskProvider>().remove(task.id);
    if (!context.mounted) return;
    Navigator.pop(context);
    messenger.showSnackBar(
      const SnackBar(content: Text('Tâche supprimée')),
    );
  }

  Future<void> _editTask(BuildContext context, Task task) async {
    final updated = await Navigator.pushNamed<Task>(
      context,
      AppRoutes.form,
      arguments: task,
    );
    if (updated != null && context.mounted) {
      await context.read<TaskProvider>().update(updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final task = context.watch<TaskProvider>().findById(taskId);

    if (task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Détail')),
        body: const Center(child: Text("Cette tâche n'existe plus")),
      );
    }

    final dateStr = DateFormat('dd/MM/yyyy').format(task.dueDate);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail de la tâche'),
        actions: [
          IconButton(
            tooltip: 'Supprimer',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmDelete(context, task),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PriorityDot(task: task, radius: 24),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Priorité : ${task.priority.label}',
                        style: theme.textTheme.labelLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        task.title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          decoration: task.status == TaskStatus.done
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.flag_outlined, size: 20),
                        const SizedBox(width: 8),
                        Text('Statut : ${task.status.label}'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.event,
                          size: 20,
                          color: task.isOverdue ? theme.colorScheme.error : null,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Échéance : $dateStr',
                          style: TextStyle(
                            color: task.isOverdue ? theme.colorScheme.error : null,
                            fontWeight: task.isOverdue ? FontWeight.w600 : null,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 28),
                    Text(
                      'Description',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      task.description.isEmpty
                          ? 'Pas de description'
                          : task.description,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.tonalIcon(
                  onPressed: () =>
                      context.read<TaskProvider>().changeStatus(task),
                  icon: const Icon(Icons.sync),
                  label: const Text('Changer le statut'),
                ),
                FilledButton.icon(
                  onPressed: () => _editTask(context, task),
                  icon: const Icon(Icons.edit),
                  label: const Text('Modifier'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
