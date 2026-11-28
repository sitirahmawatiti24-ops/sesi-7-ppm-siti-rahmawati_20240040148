import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';
import '../core/async_body.dart';
import '../core/formatters.dart';
import 'tasks_view_model.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  late final TasksViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = TasksViewModel(
      taskRepository: context.read<TaskRepository>(),
    )..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          return AsyncBody(
            isLoading: _viewModel.isLoading,
            error: _viewModel.error,
            onRetry: _viewModel.load,
            builder: (context) {
              final pending = _viewModel.pendingTasks;
              final done = _viewModel.completedTasks;
              final theme = Theme.of(context);

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    'Belum Selesai (${pending.length})',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (pending.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Text('Tidak ada tugas yang tertunda. 🎀'),
                    )
                  else
                    for (final task in pending) _taskTile(task),
                  const SizedBox(height: 16),
                  Text(
                    'Selesai (${done.length})',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (done.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Text('Belum ada tugas yang selesai.'),
                    )
                  else
                    for (final task in done) _taskTile(task),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _taskTile(Task task) {
    return Card(
      key: ValueKey(task.id),
      margin: const EdgeInsets.only(bottom: 10),
      child: CheckboxListTile(
        value: task.isDone,
        onChanged: (_) => _viewModel.toggle(task),
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(
          task.title,
          style: task.isDone
              ? const TextStyle(decoration: TextDecoration.lineThrough)
              : null,
        ),
        subtitle: Text(
          '${task.courseName}\nTenggat ${formatDate(task.dueDate)}',
        ),
        isThreeLine: true,
      ),
    );
  }
}
