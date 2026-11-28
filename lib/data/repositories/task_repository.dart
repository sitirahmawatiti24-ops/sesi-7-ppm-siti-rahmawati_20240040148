import 'package:flutter/foundation.dart';

import '../../domain/models/task.dart';
import '../services/campus_service.dart';

/// Repository tugas sekaligus [ChangeNotifier]: Beranda, halaman Tugas, dan
/// badge tab ikut berubah saat tugas dicentang karena semuanya mendengarkan
/// satu sumber data ini.
class TaskRepository extends ChangeNotifier {
  TaskRepository({required CampusService service}) : _service = service;

  final CampusService _service;

  List<Task> _tasks = const [];
  bool _loaded = false;
  Future<void>? _inFlight;

  List<Task> get tasks => List.unmodifiable(_tasks);
  List<Task> get pendingTasks => _tasks.where((t) => !t.isDone).toList();
  List<Task> get completedTasks => _tasks.where((t) => t.isDone).toList();
  int get pendingCount => pendingTasks.length;

  /// Memuat tugas dari service. Aman dipanggil berkali-kali (Beranda dan
  /// halaman Tugas): request hanya sekali kecuali [force] = true.
  Future<void> loadTasks({bool force = false}) {
    if (_loaded && !force) return Future<void>.value();
    return _inFlight ??= _fetch();
  }

  Future<void> _fetch() async {
    try {
      _tasks = await _service.fetchTasks();
      _loaded = true;
      notifyListeners();
    } finally {
      _inFlight = null;
    }
  }

  /// Balik status selesai/belum sebuah tugas.
  void toggle(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    final updated = [..._tasks];
    updated[index] = updated[index].copyWith(isDone: !updated[index].isDone);
    _tasks = updated;
    notifyListeners();
  }
}
