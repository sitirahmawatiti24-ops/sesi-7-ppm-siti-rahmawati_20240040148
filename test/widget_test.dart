import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/domain/models/course.dart';
import 'package:nusa_kampus/domain/models/task.dart';

void main() {
  test('Course.fromJson membaca semua field', () {
    final course = Course.fromJson({
      'id': 'c1',
      'name': 'Basis Data',
      'lecturer': 'Dr. Rina Kusuma',
      'room': 'R. 204',
      'day': 1,
      'startTime': '08:00',
      'endTime': '10:00',
    });

    expect(course.name, 'Basis Data');
    expect(course.day, 1);
    expect(course.timeRange, '08:00 – 10:00');
  });

  test('Task.copyWith hanya mengubah field yang diberikan', () {
    final task = Task.fromJson({
      'id': 't1',
      'title': 'Laporan',
      'courseName': 'Basis Data',
      'dueDate': '2026-12-01T00:00:00.000',
    });
    final done = task.copyWith(isDone: true);

    expect(task.isDone, isFalse); // objek lama tidak berubah
    expect(done.isDone, isTrue);
    expect(done.id, task.id);
    expect(done.title, task.title);
    expect(done.dueDate, task.dueDate);
  });
}
