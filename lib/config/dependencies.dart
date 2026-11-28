import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/announcement_repository.dart';
import '../data/repositories/schedule_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/services/campus_service.dart';

/// Semua service dan repository didaftarkan di sini. Urutan penting:
/// service lebih dulu karena dibaca (`context.read`) oleh repository.
List<SingleChildWidget> get providers => [
      Provider<CampusService>(create: (_) => const CampusService()),
      Provider<ScheduleRepository>(
        create: (context) => ScheduleRepository(service: context.read()),
      ),
      ChangeNotifierProvider<TaskRepository>(
        create: (context) => TaskRepository(service: context.read()),
      ),
      Provider<AnnouncementRepository>(
        create: (context) => AnnouncementRepository(service: context.read()),
      ),
    ];
