enum Priority {
  low('Basse'),
  medium('Moyenne'),
  high('Haute');

  const Priority(this.label);
  final String label;
}

enum TaskStatus {
  todo('À faire'),
  inProgress('En cours'),
  done('Terminé');

  const TaskStatus(this.label);
  final String label;

  /// Statut suivant : À faire -> En cours -> Terminé -> À faire.
  TaskStatus get next => values[(index + 1) % values.length];
}

class Task {
  final String id;
  final String title;
  final String description;
  final Priority priority;
  final TaskStatus status;
  final DateTime dueDate;

  const Task({
    required this.id,
    required this.title,
    this.description = '',
    required this.priority,
    this.status = TaskStatus.todo,
    required this.dueDate,
  });

  bool get isOverdue {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDay = DateTime(dueDate.year, dueDate.month, dueDate.day);
    return dueDay.isBefore(today) && status != TaskStatus.done;
  }

  Task copyWith({
    String? title,
    String? description,
    Priority? priority,
    TaskStatus? status,
    DateTime? dueDate,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
    );
  }

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        priority: Priority.values.byName(json['priority'] as String),
        status: TaskStatus.values.byName(json['status'] as String),
        dueDate: DateTime.parse(json['dueDate'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'priority': priority.name,
        'status': status.name,
        'dueDate': dueDate.toIso8601String(),
      };
}
