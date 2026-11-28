import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/schedule_repository.dart';
import 'package:nusa_kampus/data/repositories/task_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/ui/home/home_view_model.dart';

void main() {
  const service = CampusService(delay: Duration.zero);

  HomeViewModel build(TaskRepository tasks, DateTime now) => HomeViewModel(
        scheduleRepository: ScheduleRepository(service: service),
        taskRepository: tasks,
        now: () => now,
      );

  test('Beranda menggabungkan kuliah hari ini dan tugas belum selesai',
      () async {
    final tasks = TaskRepository(service: service);
    // Senin, 30 Nov 2026
    final vm = build(tasks, DateTime(2026, 11, 30));

    await vm.load();

    expect(vm.isWeekday, isTrue);
    expect(vm.todayCourses.every((c) => c.day == DateTime.monday), isTrue);
    expect(vm.todayCourses, isNotEmpty);
    expect(vm.pendingTasks.length, tasks.pendingCount);
  });

  test('akhir pekan menampilkan kuliah Senin berikutnya', () async {
    final vm = build(TaskRepository(service: service), DateTime(2026, 11, 29));

    await vm.load();

    expect(vm.isWeekday, isFalse);
    expect(vm.displayDay, DateTime.monday);
    expect(vm.todayCourses, isNotEmpty);
  });

  test('Beranda ikut berubah saat tugas dicentang', () async {
    final tasks = TaskRepository(service: service);
    final vm = build(tasks, DateTime(2026, 11, 30));
    await vm.load();
    var notified = 0;
    vm.addListener(() => notified++);
    final before = vm.pendingTasks.length;

    tasks.toggle(vm.pendingTasks.first.id);

    expect(vm.pendingTasks.length, before - 1);
    expect(notified, 1);
  });
}
