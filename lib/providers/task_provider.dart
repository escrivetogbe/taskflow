import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../services/storage_service.dart';

class TaskProvider extends ChangeNotifier {
  final StorageService _storage;
  final List<Task> _tasks = [];
  TaskStatus? _filter;
  bool _isLoading = false;

  TaskProvider({StorageService? storage})
      : _storage = storage ?? StorageService();

  bool get isLoading => _isLoading;
  TaskStatus? get filter => _filter;
  List<Task> get allTasks => List.unmodifiable(_tasks);

  List<Task> get tasks {
    if (_filter == null) return List.unmodifiable(_tasks);
    return _tasks.where((t) => t.status == _filter).toList();
  }

  Task? findById(String id) {
    for (final t in _tasks) {
      if (t.id == id) return t;
    }
    return null;
  }

  int get doneCount => _tasks.where((t) => t.status == TaskStatus.done).length;

  double get progress => _tasks.isEmpty ? 0.0 : doneCount / _tasks.length;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    final loaded = await _storage.load();
    _tasks
      ..clear()
      ..addAll(loaded);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> add(Task task) async {
    _tasks.add(task);
    notifyListeners();
    await _storage.save(_tasks);
  }

  Future<void> update(Task task) async {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      notifyListeners();
      await _storage.save(_tasks);
    }
  }

  Future<void> remove(String id) async {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
    await _storage.save(_tasks);
  }

  Future<void> changeStatus(Task task) async {
    await update(task.copyWith(status: task.status.next));
  }

  void setFilter(TaskStatus? status) {
    _filter = status;
    notifyListeners();
  }
}
