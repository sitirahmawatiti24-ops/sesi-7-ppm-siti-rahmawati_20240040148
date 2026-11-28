# 🎓 NusaKampus

Aplikasi Flutter sederhana untuk melihat **jadwal kuliah, tugas, dan pengumuman kampus**, dibangun dengan **arsitektur berlapis** (View, ViewModel, Repository, Service) sesuai panduan arsitektur resmi Flutter. Proyek ini dibuat sebagai **Tugas Sesi 7: Membangun Aplikasi Berskala Besar**.

## Fitur

Empat halaman dalam satu `NavigationBar`:

| Tab | Isi |
|---|---|
| **Beranda** | Kuliah hari ini dan tugas yang belum selesai, hasil gabungan `ScheduleRepository` dan `TaskRepository`. Saat akhir pekan, yang tampil adalah kuliah Senin berikutnya. |
| **Jadwal** | Jadwal kuliah per hari dengan `SegmentedButton` (Senin sampai Jumat). |
| **Tugas** | Daftar tugas dengan `CheckboxListTile`. Tugas yang dicentang pindah ke bagian **Selesai**, dan bisa di-uncheck kembali. |
| **Pengumuman** | Fitur tambahan: daftar pengumuman kampus (kategori, tanggal, isi), terbaru di atas. |

Badge pada tab **Tugas** menunjukkan jumlah tugas belum selesai dan ikut berubah saat tugas dicentang, begitu juga isi Beranda.

## Arsitektur

```
        ┌──────────────────────────────┐
 UI     │  View (Screen)               │  menampilkan state, meneruskan aksi
        └──────────────┬───────────────┘
                       │ ListenableBuilder
        ┌──────────────▼───────────────┐
 UI     │  ViewModel (ChangeNotifier)  │  isLoading, error, load(), state layar
        └──────────────┬───────────────┘
                       │ context.read()
        ┌──────────────▼───────────────┐
 Data   │  Repository                  │  sumber kebenaran data, cache
        └──────────────┬───────────────┘
        ┌──────────────▼───────────────┐
 Data   │  Service (CampusService)     │  data mentah (simulasi server)
        └──────────────────────────────┘
```

- **View** hanya menggambar UI. Setiap halaman membuat ViewModel-nya di `initState()` dan memanggil `load()`, lalu menampilkannya dengan `ListenableBuilder`.
- **ViewModel** menyimpan `isLoading`, `error`, dan data layar. Semua ViewModel mewarisi `BaseViewModel` (`ui/core`) agar pola loading dan error seragam.
- **Repository** menyimpan dan mengolah data, tanpa tahu apa pun tentang UI. `TaskRepository` adalah `ChangeNotifier`, sehingga Beranda, tab Tugas, dan badge mendengarkan satu sumber yang sama.
- **Service** (`CampusService`) mengembalikan data contoh lewat `Future.delayed()` sebagai simulasi server.
- **Dependency injection**: service dan semua repository didaftarkan di `config/dependencies.dart` dengan `MultiProvider`, lalu diambil dengan `context.read()`.

## Struktur Proyek

```
lib/
├── main.dart
├── app.dart                              # MultiProvider + MaterialApp
├── config/
│   └── dependencies.dart                 # daftar service & repository
├── domain/
│   └── models/
│       ├── course.dart
│       ├── task.dart                     # + copyWith()
│       └── announcement.dart
├── data/
│   ├── services/
│   │   └── campus_service.dart
│   └── repositories/
│       ├── schedule_repository.dart
│       ├── task_repository.dart          # ChangeNotifier
│       └── announcement_repository.dart
└── ui/
    ├── core/                             # BaseViewModel, AsyncBody, widget & helper bersama
    ├── shell/
    │   └── app_shell.dart                # NavigationBar + badge
    ├── home/
    ├── schedule/
    ├── tasks/
    └── announcements/
        ├── announcements_view_model.dart
        └── announcements_screen.dart
test/
├── announcements_view_model_test.dart
├── task_repository_test.dart
├── home_view_model_test.dart
└── widget_test.dart                      # test model (fromJson, copyWith)
```

## Cara Menjalankan

Prasyarat: [Flutter SDK](https://docs.flutter.dev/get-started/install) terpasang dan perangkat/emulator tersedia.

```bash
# 1. Buat folder platform (android, ios, web, dll.) jika belum ada
flutter create --project-name nusa_kampus .

# 2. Unduh dependensi
flutter pub get

# 3. Jalankan
flutter run
```

## Pengujian

```bash
flutter test
```

| File test | Yang diuji |
|---|---|
| `announcements_view_model_test.dart` | State awal, `load()` berhasil (data terurut terbaru), notifikasi listener, dan `load()` gagal (error terisi). |
| `task_repository_test.dart` | Memuat tugas, `toggle` memindahkan tugas ke Selesai dan memberi tahu listener, toggle dua kali mengembalikan status. |
| `home_view_model_test.dart` | Beranda menggabungkan jadwal dan tugas, perilaku akhir pekan, dan ikut berubah saat tugas dicentang. |
| `widget_test.dart` | `Course.fromJson` dan `Task.copyWith`. |

## Screenshot

### Beranda (sebelum tugas dicentang)
![Beranda sebelum](screenshots/01_beranda_sebelum.png)

### Beranda (sesudah tugas dicentang)
![Beranda sesudah](screenshots/02_beranda_sesudah.png)

### Jadwal
![Jadwal](screenshots/03_jadwal.png)

### Tugas
![Tugas](screenshots/04_tugas.png)

### Pengumuman
![Pengumuman](screenshots/05_pengumuman.png)

### Hasil `flutter test`
![flutter test](screenshots/06_flutter_test.png)

## Catatan

- Data berasal dari `CampusService` (data contoh dengan jeda 800 ms), bukan server sungguhan. Tanggal tenggat tugas dan tanggal pengumuman dihitung relatif terhadap hari ini.
- Status centang tugas disimpan di memori, jadi kembali ke awal saat aplikasi dimulai ulang.

## Pembuat

Nama: ____________________  
NIM: ____________________
