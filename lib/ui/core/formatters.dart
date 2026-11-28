const List<String> _dayNames = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];

const List<String> _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

/// 1 -> "Senin"
String dayName(int weekday) => _dayNames[weekday - 1];

/// 1 -> "Sen"
String shortDayName(int weekday) => _dayNames[weekday - 1].substring(0, 3);

/// DateTime -> "29 Nov 2026"
String formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';
