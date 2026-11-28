/// Satu sesi kuliah dalam jadwal mingguan.
class Course {
  final String id;
  final String name;
  final String lecturer;
  final String room;

  /// Hari kuliah: 1 = Senin ... 5 = Jumat (sama dengan DateTime.weekday).
  final int day;
  final String startTime; // contoh: "08:00"
  final String endTime; // contoh: "10:30"

  const Course({
    required this.id,
    required this.name,
    required this.lecturer,
    required this.room,
    required this.day,
    required this.startTime,
    required this.endTime,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String,
      name: json['name'] as String,
      lecturer: json['lecturer'] as String,
      room: json['room'] as String,
      day: (json['day'] as num).toInt(),
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
    );
  }

  String get timeRange => '$startTime – $endTime';
}
