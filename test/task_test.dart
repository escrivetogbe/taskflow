import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/models/task.dart';

void main() {
  group('Task model unit tests', () {
    test('TaskStatus.next fait tourner les statuts en boucle', () {
      expect(TaskStatus.todo.next, TaskStatus.inProgress);
      expect(TaskStatus.inProgress.next, TaskStatus.done);
      expect(TaskStatus.done.next, TaskStatus.todo);
    });

    test('toJson et fromJson conservent toutes les proprietes de la tache', () {
      final original = Task(
        id: '42',
        title: 'Livrer le sprint 4',
        description: 'Verifier la serialisation JSON',
        priority: Priority.high,
        status: TaskStatus.inProgress,
        dueDate: DateTime(2026, 12, 15),
      );

      final map = original.toJson();
      final restored = Task.fromJson(map);

      expect(restored.id, original.id);
      expect(restored.title, original.title);
      expect(restored.description, original.description);
      expect(restored.priority, original.priority);
      expect(restored.status, original.status);
      expect(restored.dueDate, original.dueDate);
    });

    test('isOverdue est vrai uniquement si echeance passee et non terminee', () {
      final pastDate = DateTime.now().subtract(const Duration(days: 3));
      final futureDate = DateTime.now().add(const Duration(days: 5));

      final overdueTodo = Task(
        id: '1',
        title: 'En retard',
        priority: Priority.medium,
        status: TaskStatus.todo,
        dueDate: pastDate,
      );
      final pastButDone = overdueTodo.copyWith(status: TaskStatus.done);
      final futureTodo = overdueTodo.copyWith(dueDate: futureDate);

      expect(overdueTodo.isOverdue, isTrue);
      expect(pastButDone.isOverdue, isFalse);
      expect(futureTodo.isOverdue, isFalse);
    });
  });
}
