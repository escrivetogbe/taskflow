import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class TaskSearchBar extends StatefulWidget {
  const TaskSearchBar({super.key});

  @override
  State<TaskSearchBar> createState() => _TaskSearchBarState();
}

class _TaskSearchBarState extends State<TaskSearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {});
    context.read<TaskProvider>().setQuery(value);
  }

  void _clear() {
    _controller.clear();
    setState(() {});
    context.read<TaskProvider>().setQuery('');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: SearchBar(
        controller: _controller,
        hintText: 'Rechercher une tâche...',
        leading: const Icon(Icons.search),
        elevation: const WidgetStatePropertyAll(1),
        onChanged: _onChanged,
        trailing: _controller.text.isNotEmpty
            ? [
                IconButton(
                  tooltip: 'Effacer la recherche',
                  icon: const Icon(Icons.close),
                  onPressed: _clear,
                ),
              ]
            : null,
      ),
    );
  }
}
