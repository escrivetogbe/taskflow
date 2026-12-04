import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskflow/main.dart';
import 'package:taskflow/providers/settings_provider.dart';
import 'package:taskflow/providers/task_provider.dart';

void main() {
  late TaskProvider taskProvider;
  late SettingsProvider settingsProvider;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    taskProvider = TaskProvider();
    settingsProvider = SettingsProvider();
  });

  Widget buildTestApp() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<TaskProvider>.value(value: taskProvider),
        ChangeNotifierProvider<SettingsProvider>.value(value: settingsProvider),
      ],
      child: const TaskFlowApp(),
    );
  }

  testWidgets('1. La liste vide affiche Aucune tâche pour le moment', (tester) async {
    await tester.runAsync(() async {
      await taskProvider.init();
      await settingsProvider.init();
    });

    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    expect(find.text('Aucune tâche pour le moment'), findsOneWidget);
  });

  testWidgets('2. Le formulaire refuse un titre vide', (tester) async {
    await tester.runAsync(() async {
      await taskProvider.init();
      await settingsProvider.init();
    });

    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    expect(find.text('Le titre est obligatoire'), findsOneWidget);
  });

  testWidgets('3. Ajouter une tache par le formulaire la fait apparaitre dans la liste', (tester) async {
    await tester.runAsync(() async {
      await taskProvider.init();
      await settingsProvider.init();
    });

    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Titre'),
      'Préparer la soutenance',
    );
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    expect(find.text('Préparer la soutenance'), findsOneWidget);
  });

  testWidgets('4. La recherche masque les taches qui ne correspondent pas', (tester) async {
    await tester.runAsync(() async {
      await taskProvider.init();
      await settingsProvider.init();
    });

    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Titre'),
      'Corriger les bugs UI',
    );
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(SearchBar), 'facturation');
    await tester.pumpAndSettle();

    expect(find.text('Corriger les bugs UI'), findsNothing);
    expect(
      find.text('Aucune tâche ne correspond à votre recherche'),
      findsOneWidget,
    );
  });
}
