import 'package:flutter/material.dart';

import '../../domain/models/course.dart';

/// Kartu satu mata kuliah (dipakai di Beranda dan Jadwal).
class CourseTile extends StatelessWidget {
  const CourseTile({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(
            Icons.menu_book_rounded,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          course.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${course.timeRange} • ${course.room}\n${course.lecturer}',
        ),
        isThreeLine: true,
      ),
    );
  }
}
