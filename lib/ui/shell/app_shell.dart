import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/task_repository.dart';
import '../announcements/announcements_screen.dart';
import '../home/home_screen.dart';
import '../schedule/schedule_screen.dart';
import '../tasks/tasks_screen.dart';

/// Kerangka utama: satu NavigationBar untuk 4 halaman.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack menjaga state tiap tab agar tidak dimuat ulang.
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          ScheduleScreen(),
          TasksScreen(),
          AnnouncementsScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Jadwal',
          ),
          NavigationDestination(
            icon: _TasksIcon(selected: false),
            selectedIcon: _TasksIcon(selected: true),
            label: 'Tugas',
          ),
          NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            selectedIcon: Icon(Icons.campaign),
            label: 'Pengumuman',
          ),
        ],
      ),
    );
  }
}

/// Ikon tab Tugas dengan badge jumlah tugas belum selesai.
/// Mendengarkan TaskRepository sehingga ikut berubah saat tugas dicentang.
class _TasksIcon extends StatelessWidget {
  const _TasksIcon({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final repository = context.read<TaskRepository>();
    return ListenableBuilder(
      listenable: repository,
      builder: (context, _) {
        final count = repository.pendingCount;
        return Badge(
          isLabelVisible: count > 0,
          label: Text('$count'),
          child: Icon(
            selected ? Icons.checklist_rtl : Icons.checklist_rtl_outlined,
          ),
        );
      },
    );
  }
}
