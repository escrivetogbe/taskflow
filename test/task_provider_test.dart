import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskflow/models/task.dart';
import 'package:taskflow/providers/task_provider.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('setQuery filtre sans tenir compte des majuscules et se combine avec setFilter', () async {
    final provider = TaskProvider();
    await provider.init();

    await provider.add(
      Task(
        id: '1',
        title: 'Rédiger le rapport final',
        description: 'Version Word complète',
        priority: Priority.high,
        status: TaskStatus.inProgress,
        dueDate: DateTime(2026, 12, 20),
      ),
    );
    await provider.add(
      Task(
        id: '2',
        title: ' Envoyer le rapport au client',
        description: 'Format PDF',
        priority: Priority.medium,
        status: TaskStatus.done,
        dueDate: DateTime(2026, 12, 22),
      ),
    );
    await provider.add(
      Task(
        id: '3',
        title: 'Préparer la démo',
        description: 'Tester le mode grand écran',
        priority: Priority.low,
        status: TaskStatus.inProgress,
        dueDate: DateTime(2026, 12, 24),
      ),
    );

    provider.setQuery('RAPPORT');
    expect(provider.tasks.length, 2);
    expect(
      provider.tasks.every((t) => t.title.toLowerCase().contains('rapport')),
      isTrue,
    );

    provider.setFilter(TaskStatus.inProgress);
    expect(provider.tasks.length, 1);
    expect(provider.tasks.first.id, '1');
  });
}
