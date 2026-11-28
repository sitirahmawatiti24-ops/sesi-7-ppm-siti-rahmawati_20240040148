import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';
import '../core/base_view_model.dart';

/// Menggabungkan data ScheduleRepository dan TaskRepository untuk Beranda.
class HomeViewModel extends BaseViewModel {
  HomeViewModel({
    required ScheduleRepository scheduleRepository,
    required TaskRepository taskRepository,
    DateTime Function()? now,
  })  : _schedule = scheduleRepository,
        _tasks = taskRepository,
        _now = now ?? DateTime.now {
    // Saat tugas dicentang di tab lain, Beranda ikut diperbarui.
    _tasks.addListener(notifyListeners);
  }

  final ScheduleRepository _schedule;
  final TaskRepository _tasks;
  final DateTime Function() _now;

  List<Course> _todayCourses = const [];

  /// Apakah hari ini hari kuliah (Senin–Jumat).
  bool get isWeekday => _now().weekday <= DateTime.friday;

  /// Hari yang ditampilkan: hari ini, atau Senin berikutnya saat akhir pekan.
  int get displayDay => isWeekday ? _now().weekday : DateTime.monday;

  List<Course> get todayCourses => _todayCourses;
  List<Task> get pendingTasks => _tasks.pendingTasks;

  @override
  Future<void> load() {
    return runLoad(
      () async {
        _todayCourses = await _schedule.getCoursesOn(displayDay);
        await _tasks.loadTasks();
      },
      errorMessage: 'Gagal memuat beranda. Coba lagi.',
    );
  }

  @override
  void dispose() {
    _tasks.removeListener(notifyListeners);
    super.dispose();
  }
}
