import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';
import '../core/base_view_model.dart';

class TasksViewModel extends BaseViewModel {
  TasksViewModel({required TaskRepository taskRepository})
      : _tasks = taskRepository {
    _tasks.addListener(notifyListeners);
  }

  final TaskRepository _tasks;

  List<Task> get pendingTasks => _tasks.pendingTasks;
  List<Task> get completedTasks => _tasks.completedTasks;

  /// Dipanggil saat checkbox ditekan.
  void toggle(Task task) => _tasks.toggle(task.id);

  @override
  Future<void> load() {
    // Dibaca sebelum runLoad mengosongkan error: kalau sebelumnya gagal,
    // paksa muat ulang dari service.
    final isRetry = error != null;
    return runLoad(
      () => _tasks.loadTasks(force: isRetry),
      errorMessage: 'Gagal memuat tugas. Coba lagi.',
    );
  }

  @override
  void dispose() {
    _tasks.removeListener(notifyListeners);
    super.dispose();
  }
}
