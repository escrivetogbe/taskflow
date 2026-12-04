import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';

class TaskListScreen extends StatefulWidget {
  final List<Task>? initialTasks;

  const TaskListScreen({super.key, this.initialTasks});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  late final List<Task> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = widget.initialTasks ??
        [
          Task(
            id: '1',
            title: 'Maquetter les écrans',
            description: 'Préparer la structure des vues principales.',
            priority: Priority.high,
            status: TaskStatus.inProgress,
            dueDate: DateTime(2026, 11, 20),
          ),
          Task(
            id: '2',
            title: 'Configurer le dépôt Git',
            description: 'Initialiser la branche main et PROJET.md.',
            priority: Priority.low,
            status: TaskStatus.done,
            dueDate: DateTime(2026, 12, 1),
          ),
          Task(
            id: '3',
            title: 'Rédiger le rapport technique',
            description: 'Documenter chaque sprint avec captures.',
            priority: Priority.medium,
            status: TaskStatus.todo,
            dueDate: DateTime(2026, 12, 20),
          ),
        ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskFlow'),
      ),
      body: _tasks.isEmpty
          ? const Center(child: Text('Aucune tâche pour le moment'))
          : ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, i) => TaskTile(task: _tasks[i]),
            ),
    );
  }
}
