import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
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

  TaskStatus? _filter; // null = toutes les tâches

  TaskStatus? get filter => _filter;
  List<Task> get allTasks => List.unmodifiable(_tasks);

  /// Tâches affichées : toutes, ou seulement celles du statut choisi.
  List<Task> get tasks {
    if (_filter == null) return List.unmodifiable(_tasks);
    return _tasks.where((t) => t.status == _filter).toList();
  }

  int get doneCount => _tasks.where((t) => t.status == TaskStatus.done).length;

  double get progress => _tasks.isEmpty ? 0.0 : doneCount / _tasks.length;

  void add(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void update(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      notifyListeners();
    }
  }

  void remove(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void changeStatus(Task task) {
    update(task.copyWith(status: task.status.next));
  }

  void setFilter(TaskStatus? status) {
    _filter = status;
    notifyListeners();
  }
}
