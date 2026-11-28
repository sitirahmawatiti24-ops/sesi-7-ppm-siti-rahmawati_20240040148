import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/announcement_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/domain/models/announcement.dart';
import 'package:nusa_kampus/ui/announcements/announcements_view_model.dart';

/// Service palsu yang selalu gagal, untuk menguji jalur error.
class _FailingService extends CampusService {
  const _FailingService() : super(delay: Duration.zero);

  @override
  Future<List<Announcement>> fetchAnnouncements() async {
    throw Exception('server mati');
  }
}

AnnouncementsViewModel _buildViewModel(CampusService service) {
  return AnnouncementsViewModel(
    repository: AnnouncementRepository(service: service),
  );
}

void main() {
  group('AnnouncementsViewModel', () {
    test('awalnya isLoading true, belum ada data dan error', () {
      final vm = _buildViewModel(const CampusService(delay: Duration.zero));

      expect(vm.isLoading, isTrue);
      expect(vm.error, isNull);
      expect(vm.announcements, isEmpty);
    });

    test('load() berhasil mengisi pengumuman terbaru lebih dulu', () async {
      final vm = _buildViewModel(const CampusService(delay: Duration.zero));

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
      expect(vm.announcements, isNotEmpty);
      for (var i = 0; i < vm.announcements.length - 1; i++) {
        expect(
          vm.announcements[i].date.isAfter(vm.announcements[i + 1].date) ||
              vm.announcements[i].date
                  .isAtSameMomentAs(vm.announcements[i + 1].date),
          isTrue,
        );
      }
    });

    test('load() memberi tahu listener saat mulai dan selesai', () async {
      final vm = _buildViewModel(const CampusService(delay: Duration.zero));
      var notifications = 0;
      vm.addListener(() => notifications++);

      await vm.load();

      expect(notifications, greaterThanOrEqualTo(2));
    });

    test('load() gagal mengisi error dan tidak ada data', () async {
      final vm = _buildViewModel(const _FailingService());

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNotNull);
      expect(vm.announcements, isEmpty);
    });
  });
}
