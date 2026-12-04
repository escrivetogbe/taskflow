import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_routes.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../widgets/progress_header.dart';
import '../widgets/task_search_bar.dart';
import '../widgets/task_tile.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  Future<void> _openCreateForm(BuildContext context) async {
    final created = await Navigator.pushNamed<Task>(
      context,
      AppRoutes.form,
    );
    if (created != null && context.mounted) {
      await context.read<TaskProvider>().add(created);
    }
  }

  Widget _buildFilterChips(BuildContext context, TaskStatus? current) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          ChoiceChip(
            label: const Text('Toutes'),
            selected: current == null,
            onSelected: (_) => context.read<TaskProvider>().setFilter(null),
          ),
          const SizedBox(width: 8),
          ...TaskStatus.values.map(
            (status) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(status.label),
                selected: current == status,
                onSelected: (_) =>
                    context.read<TaskProvider>().setFilter(status),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, Task task, {bool asCard = false}) {
    final tile = TaskTile(
      task: task,
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.detail,
        arguments: task.id,
      ),
    );

    final child = asCard
        ? Card(
            margin: EdgeInsets.zero,
            child: Center(child: tile),
          )
        : tile;

    return Dismissible(
      key: ValueKey(task.id),
      background: Container(
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: asCard ? BorderRadius.circular(12) : null,
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        context.read<TaskProvider>().remove(task.id);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tâche supprimée')),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final tasks = provider.tasks;
    final emptyMessage = provider.query.isNotEmpty
        ? 'Aucune tâche ne correspond à votre recherche'
        : 'Aucune tâche pour le moment';

    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskFlow'),
        actions: [
          IconButton(
            tooltip: 'Paramètres',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
        ],
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const ProgressHeader(),
                const TaskSearchBar(),
                _buildFilterChips(context, provider.filter),
                Expanded(
                  child: tasks.isEmpty
                      ? Center(child: Text(emptyMessage))
                      : LayoutBuilder(
                          builder: (context, constraints) {
                            if (constraints.maxWidth < 600) {
                              return ListView.builder(
                                itemCount: tasks.length,
                                itemBuilder: (context, i) =>
                                    _buildItem(context, tasks[i]),
                              );
                            }
                            return GridView.builder(
                              padding: const EdgeInsets.all(12),
                              gridDelegate:
                                  const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 360,
                                mainAxisExtent: 80,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                              ),
                              itemCount: tasks.length,
                              itemBuilder: (context, i) => _buildItem(
                                context,
                                tasks[i],
                                asCard: true,
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openCreateForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
