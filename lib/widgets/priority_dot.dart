import 'package:flutter/material.dart';
import '../models/task.dart';

class PriorityDot extends StatelessWidget {
  final Task task;
  final double radius;

  const PriorityDot({
    super.key,
    required this.task,
    this.radius = 8,
  });

  Color _color(Priority priority) {
    switch (priority) {
      case Priority.low:
        return Colors.green;
      case Priority.medium:
        return Colors.orange;
      case Priority.high:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: _color(task.priority),
    );
  }
}
