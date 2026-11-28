import 'package:flutter/foundation.dart';

/// Dasar semua ViewModel: punya [isLoading], [error], dan [load].
abstract class BaseViewModel extends ChangeNotifier {
  bool _isLoading = true;
  String? _error;
  bool _disposed = false;

  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Memuat data halaman. Dipanggil View saat pertama dibuka dan saat "Coba Lagi".
  Future<void> load();

  /// Membungkus proses muat: atur isLoading dan error secara konsisten.
  @protected
  Future<void> runLoad(
    Future<void> Function() action, {
    required String errorMessage,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await action();
    } catch (_) {
      _error = errorMessage;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Mencegah error "used after being disposed" jika layar sudah ditutup
  // sebelum proses async selesai.
  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
