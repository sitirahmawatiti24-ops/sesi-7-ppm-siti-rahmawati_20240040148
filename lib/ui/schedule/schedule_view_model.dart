import '../../data/repositories/schedule_repository.dart';
import '../../domain/models/course.dart';
import '../core/base_view_model.dart';

class ScheduleViewModel extends BaseViewModel {
  ScheduleViewModel({
    required ScheduleRepository scheduleRepository,
    DateTime Function()? now,
  })  : _schedule = scheduleRepository,
        _selectedDay = _initialDay((now ?? DateTime.now)().weekday);

  final ScheduleRepository _schedule;

  int _selectedDay;
  List<Course> _courses = const [];

  /// Hari yang sedang dipilih (1 = Senin ... 5 = Jumat).
  int get selectedDay => _selectedDay;

  /// Kuliah pada hari terpilih, urut jam mulai.
  List<Course> get coursesOfSelectedDay {
    return _courses.where((c) => c.day == _selectedDay).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  void selectDay(int weekday) {
    if (weekday == _selectedDay) return;
    _selectedDay = weekday;
    notifyListeners();
  }

  @override
  Future<void> load() {
    return runLoad(
      () async => _courses = await _schedule.getCourses(),
      errorMessage: 'Gagal memuat jadwal. Coba lagi.',
    );
  }

  // Akhir pekan -> tampilkan Senin.
  static int _initialDay(int weekday) =>
      weekday <= DateTime.friday ? weekday : DateTime.monday;
}
