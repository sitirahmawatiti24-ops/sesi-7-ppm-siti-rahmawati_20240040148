import '../../domain/models/course.dart';
import '../services/campus_service.dart';

/// Repository jadwal kuliah. Menyimpan hasil (cache) agar service
/// tidak dipanggil berulang oleh Beranda dan halaman Jadwal.
class ScheduleRepository {
  ScheduleRepository({required CampusService service}) : _service = service;

  final CampusService _service;
  List<Course>? _cache;

  Future<List<Course>> getCourses() async {
    return _cache ??= await _service.fetchCourses();
  }

  /// Kuliah pada hari tertentu (1 = Senin ... 5 = Jumat), urut jam mulai.
  Future<List<Course>> getCoursesOn(int weekday) async {
    final all = await getCourses();
    return all.where((c) => c.day == weekday).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }
}
