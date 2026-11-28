import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/schedule_repository.dart';
import '../core/async_body.dart';
import '../core/course_tile.dart';
import '../core/formatters.dart';
import 'schedule_view_model.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late final ScheduleViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ScheduleViewModel(
      scheduleRepository: context.read<ScheduleRepository>(),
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
      appBar: AppBar(title: const Text('Jadwal Kuliah')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          return AsyncBody(
            isLoading: _viewModel.isLoading,
            error: _viewModel.error,
            onRetry: _viewModel.load,
            builder: (context) {
              final courses = _viewModel.coursesOfSelectedDay;
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<int>(
                        showSelectedIcon: false,
                        segments: [
                          for (var d = DateTime.monday;
                              d <= DateTime.friday;
                              d++)
                            ButtonSegment<int>(
                              value: d,
                              label: Text(shortDayName(d)),
                            ),
                        ],
                        selected: {_viewModel.selectedDay},
                        onSelectionChanged: (s) =>
                            _viewModel.selectDay(s.first),
                      ),
                    ),
                  ),
                  Expanded(
                    child: courses.isEmpty
                        ? Center(
                            child: Text(
                              'Tidak ada kuliah hari ${dayName(_viewModel.selectedDay)}.',
                            ),
                          )
                        : ListView(
                            padding: const EdgeInsets.all(16),
                            children: [
                              for (final c in courses) CourseTile(course: c),
                            ],
                          ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
