import 'package:flutter/material.dart';
import 'models/task.dart';
import 'screens/settings_screen.dart';
import 'screens/task_detail_screen.dart';
import 'screens/task_form_screen.dart';
import 'screens/task_list_screen.dart';

class AppRoutes {
  static const home = '/';
  static const detail = '/task';
  static const form = '/form';
  static const settings = '/settings';

  static Route<dynamic>? onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const TaskListScreen());
      case form:
        final task = routeSettings.arguments as Task?;
        return MaterialPageRoute<Task>(
          builder: (_) => TaskFormScreen(task: task),
        );
      case detail:
        final taskId = routeSettings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => TaskDetailScreen(taskId: taskId),
        );
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
    }
    return null;
  }
}
