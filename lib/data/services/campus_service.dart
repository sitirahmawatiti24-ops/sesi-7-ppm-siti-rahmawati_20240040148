import '../../domain/models/announcement.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';

/// Service: sumber data mentah. Di sini "server" hanya simulasi memakai
/// [Future.delayed] dan data contoh dalam bentuk JSON (Map).
class CampusService {
  const CampusService({this.delay = const Duration(milliseconds: 800)});

  /// Lama simulasi respon server. Di test bisa diisi [Duration.zero].
  final Duration delay;

  Future<List<Course>> fetchCourses() async {
    await Future<void>.delayed(delay);
    return _coursesJson.map(Course.fromJson).toList();
  }

  Future<List<Task>> fetchTasks() async {
    await Future<void>.delayed(delay);
    final now = DateTime.now();
    String due(int days) => now.add(Duration(days: days)).toIso8601String();

    final json = <Map<String, dynamic>>[
      {
        'id': 't1',
        'title': 'Laporan praktikum Flutter',
        'courseName': 'Pemrograman Mobile',
        'dueDate': due(2),
        'isDone': false,
      },
      {
        'id': 't2',
        'title': 'Rancang ERD sistem perpustakaan',
        'courseName': 'Basis Data',
        'dueDate': due(3),
        'isDone': false,
      },
      {
        'id': 't3',
        'title': 'Konfigurasi VLAN di Packet Tracer',
        'courseName': 'Jaringan Komputer',
        'dueDate': due(4),
        'isDone': false,
      },
      {
        'id': 't4',
        'title': 'Wireframe aplikasi kampus',
        'courseName': 'Interaksi Manusia dan Komputer',
        'dueDate': due(5),
        'isDone': false,
      },
      {
        'id': 't5',
        'title': 'Ringkasan jurnal keamanan informasi',
        'courseName': 'Keamanan Informasi',
        'dueDate': due(6),
        'isDone': false,
      },
      {
        'id': 't6',
        'title': 'Presentasi studi kasus etika profesi',
        'courseName': 'Etika Profesi',
        'dueDate': due(7),
        'isDone': false,
      },
      {
        'id': 't7',
        'title': 'Quiz 1 Kecerdasan Buatan',
        'courseName': 'Kecerdasan Buatan',
        'dueDate': due(-1),
        'isDone': true,
      },
    ];
    return json.map(Task.fromJson).toList();
  }

  Future<List<Announcement>> fetchAnnouncements() async {
    await Future<void>.delayed(delay);
    final now = DateTime.now();
    String ago(int days) => now.subtract(Duration(days: days)).toIso8601String();

    final json = <Map<String, dynamic>>[
      {
        'id': 'a1',
        'title': 'Jadwal UAS Semester Ganjil Dirilis',
        'body': 'Jadwal Ujian Akhir Semester sudah tersedia di portal akademik. '
            'Periksa ruang dan jam ujianmu, lalu laporkan jika ada bentrok '
            'paling lambat akhir pekan ini.',
        'category': 'Akademik',
        'date': ago(0),
      },
      {
        'id': 'a2',
        'title': 'Pendaftaran Beasiswa Prestasi Dibuka',
        'body': 'Beasiswa prestasi untuk mahasiswa semester 3 ke atas dengan '
            'IPK minimal 3,50. Berkas dikumpulkan ke bagian kemahasiswaan.',
        'category': 'Beasiswa',
        'date': ago(1),
      },
      {
        'id': 'a3',
        'title': 'Maintenance Wi-Fi Kampus',
        'body': 'Jaringan Wi-Fi gedung A dan B akan mati sementara pada Sabtu '
            'pukul 22.00–02.00 untuk pemeliharaan perangkat.',
        'category': 'Fasilitas',
        'date': ago(2),
      },
      {
        'id': 'a4',
        'title': 'Seminar Nasional Teknologi Informasi',
        'body': 'Seminar terbuka untuk seluruh mahasiswa di Aula Utama. '
            'Peserta mendapat sertifikat dan konsumsi.',
        'category': 'Acara',
        'date': ago(4),
      },
      {
        'id': 'a5',
        'title': 'Perpanjangan Peminjaman Buku Perpustakaan',
        'body': 'Peminjaman buku dapat diperpanjang secara online melalui '
            'portal perpustakaan hingga dua kali.',
        'category': 'Perpustakaan',
        'date': ago(6),
      },
    ];
    return json.map(Announcement.fromJson).toList();
  }

  static const List<Map<String, dynamic>> _coursesJson = [
    {
      'id': 'c1',
      'name': 'Pemrograman Mobile',
      'lecturer': 'Dimas Prasetyo, M.Kom.',
      'room': 'Lab Mobile',
      'day': 1,
      'startTime': '08:00',
      'endTime': '10:30',
    },
    {
      'id': 'c2',
      'name': 'Basis Data',
      'lecturer': 'Dr. Rina Kusuma',
      'room': 'R. 204',
      'day': 1,
      'startTime': '13:00',
      'endTime': '15:00',
    },
    {
      'id': 'c3',
      'name': 'Jaringan Komputer',
      'lecturer': 'Ir. Bagus Santoso',
      'room': 'Lab Jaringan',
      'day': 2,
      'startTime': '09:00',
      'endTime': '11:00',
    },
    {
      'id': 'c4',
      'name': 'Interaksi Manusia dan Komputer',
      'lecturer': 'Eko Nugroho, M.T.',
      'room': 'R. 301',
      'day': 2,
      'startTime': '13:00',
      'endTime': '15:00',
    },
    {
      'id': 'c5',
      'name': 'Pemrograman Mobile (Praktikum)',
      'lecturer': 'Dimas Prasetyo, M.Kom.',
      'room': 'Lab Mobile',
      'day': 3,
      'startTime': '08:00',
      'endTime': '10:00',
    },
    {
      'id': 'c6',
      'name': 'Keamanan Informasi',
      'lecturer': 'Dr. Rina Kusuma',
      'room': 'R. 105',
      'day': 3,
      'startTime': '10:30',
      'endTime': '12:30',
    },
    {
      'id': 'c7',
      'name': 'Rekayasa Perangkat Lunak',
      'lecturer': 'Eko Nugroho, M.T.',
      'room': 'R. 202',
      'day': 4,
      'startTime': '08:00',
      'endTime': '10:00',
    },
    {
      'id': 'c8',
      'name': 'Basis Data (Praktikum)',
      'lecturer': 'Dr. Rina Kusuma',
      'room': 'Lab Basis Data',
      'day': 4,
      'startTime': '13:00',
      'endTime': '15:30',
    },
    {
      'id': 'c9',
      'name': 'Kecerdasan Buatan',
      'lecturer': 'Ir. Bagus Santoso',
      'room': 'Aula Utama',
      'day': 5,
      'startTime': '09:00',
      'endTime': '11:00',
    },
    {
      'id': 'c10',
      'name': 'Etika Profesi',
      'lecturer': 'Dimas Prasetyo, M.Kom.',
      'room': 'R. 110',
      'day': 5,
      'startTime': '13:30',
      'endTime': '15:00',
    },
  ];
}
