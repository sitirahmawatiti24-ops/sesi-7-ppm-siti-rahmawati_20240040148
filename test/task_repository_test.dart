import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/task_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';

void main() {
  group('TaskRepository', () {
    late TaskRepository repository;

    setUp(() async {
      repository = TaskRepository(
        service: const CampusService(delay: Duration.zero),
      );
      await repository.loadTasks();
    });

    test('memuat tugas dan menghitung yang belum selesai', () {
      expect(repository.tasks, isNotEmpty);
      expect(repository.pendingCount, repository.pendingTasks.length);
      expect(repository.completedTasks, isNotEmpty);
    });

    test('toggle memindahkan tugas ke Selesai dan memberi tahu listener', () {
      final before = repository.pendingCount;
      final id = repository.pendingTasks.first.id;
      var notified = 0;
      repository.addListener(() => notified++);

      repository.toggle(id);

      expect(repository.pendingCount, before - 1);
      expect(repository.completedTasks.any((t) => t.id == id), isTrue);
      expect(notified, 1);
    });

    test('toggle dua kali mengembalikan tugas ke belum selesai', () {
      final before = repository.pendingCount;
      final id = repository.pendingTasks.first.id;

      repository.toggle(id);
      repository.toggle(id);

      expect(repository.pendingCount, before);
    });
  });
}
