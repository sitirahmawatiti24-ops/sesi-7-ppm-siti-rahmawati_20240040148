/// Pengumuman dari kampus.
class Announcement {
  final String id;
  final String title;
  final String body;
  final String category; // contoh: "Akademik", "Beasiswa"
  final DateTime date;

  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.date,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      category: json['category'] as String,
      date: DateTime.parse(json['date'] as String),
    );
  }
}
