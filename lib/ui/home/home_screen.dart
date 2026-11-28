import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';
import '../core/async_body.dart';
import '../core/course_tile.dart';
import '../core/formatters.dart';
import 'home_view_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HomeViewModel(
      scheduleRepository: context.read<ScheduleRepository>(),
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
      appBar: AppBar(title: const Text('Beranda')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          return AsyncBody(
            isLoading: _viewModel.isLoading,
            error: _viewModel.error,
            onRetry: _viewModel.load,
            builder: (context) => _HomeContent(viewModel: _viewModel),
          );
        },
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final courses = viewModel.todayCourses;
    final tasks = viewModel.pendingTasks;
    final dayLabel = viewModel.isWeekday
        ? 'Kuliah Hari Ini (${dayName(viewModel.displayDay)})'
        : 'Kuliah ${dayName(viewModel.displayDay)} Depan';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: theme.colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: _Stat(
                    value: '${courses.length}',
                    label: viewModel.isWeekday
                        ? 'Kuliah hari ini'
                        : 'Kuliah Senin',
                  ),
                ),
                Expanded(
                  child: _Stat(
                    value: '${tasks.length}',
                    label: 'Tugas belum selesai',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(dayLabel, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        if (courses.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('Tidak ada kuliah.'),
          )
        else
          for (final course in courses) CourseTile(course: course),
        const SizedBox(height: 12),
        Text(
          'Tugas Belum Selesai (${tasks.length})',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (tasks.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('Semua tugas sudah selesai. Kerja bagus! 🎀'),
          )
        else
          for (final task in tasks) _PendingTaskTile(task: task),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: theme.textTheme.labelMedium,
        ),
      ],
    );
  }
}

class _PendingTaskTile extends StatelessWidget {
  const _PendingTaskTile({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(Icons.radio_button_unchecked),
        title: Text(task.title),
        subtitle: Text(
          '${task.courseName}\nTenggat ${formatDate(task.dueDate)}',
        ),
        isThreeLine: true,
      ),
    );
  }
}
