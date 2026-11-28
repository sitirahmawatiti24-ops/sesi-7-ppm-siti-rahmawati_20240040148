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
<img width="977" height="816" alt="Screenshot 2026-11-29 064943" src="https://github.com/user-attachments/assets/08bab658-5488-4066-a7e8-4f58d0182319" />

### Beranda (sesudah tugas dicentang)
<img width="973" height="812" alt="Screenshot 2026-11-29 065023" src="https://github.com/user-attachments/assets/bf5fc4eb-8b8f-4cfd-ad53-8d66aa8505c7" />

### Jadwal
<img width="977" height="808" alt="Screenshot 2026-11-29 065040" src="https://github.com/user-attachments/assets/f0238358-345a-4521-8a08-6f1409e65b47" />

### Tugas
<img width="981" height="808" alt="Screenshot 2026-11-29 065058" src="https://github.com/user-attachments/assets/ef5d6c47-9fe6-4ac0-b827-b3accfbaa8db" />

### Pengumuman
<img width="983" height="815" alt="Screenshot 2026-11-29 065109" src="https://github.com/user-attachments/assets/d5ec1b11-582c-4622-beac-7acb54f9eede" />

### Hasil `flutter test`
<img width="668" height="217" alt="Screenshot 2026-11-29 065145" src="https://github.com/user-attachments/assets/693f85ae-20d2-4fc4-b1f6-9470edcbc8b7" />


## Pembuat

Nama: Siti Rahmawati 
NIM: 20240040148
