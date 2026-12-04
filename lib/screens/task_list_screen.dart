import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';
import 'task_form_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _tasks = [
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

  Future<void> _openForm({Task? task, int? index}) async {
    final result = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (_) => TaskFormScreen(task: task)),
    );
    if (result == null) return;
    setState(() {
      if (index != null) {
        _tasks[index] = result;
      } else {
        _tasks.add(result);
      }
    });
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
              itemBuilder: (context, i) {
                final task = _tasks[i];
                return Dismissible(
                  key: ValueKey(task.id),
                  background: Container(
                    color: Colors.red.shade400,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    setState(() => _tasks.removeAt(i));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Tâche supprimée')),
                    );
                  },
                  child: TaskTile(
                    task: task,
                    onTap: () => _openForm(task: task, index: i),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
