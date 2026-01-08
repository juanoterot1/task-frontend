class Task {
  Task({
    required this.id,
    required this.title,
    this.description,
    required this.completed,
    this.createdAt,
  });

  final String id;
  final String title;
  final String? description;
  final bool completed;
  final DateTime? createdAt;

  factory Task.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['_id'];
    return Task(
      id: rawId?.toString() ?? '',
      title: (json['title'] ?? '').toString(),
      description: json['description']?.toString(),
      completed: json['completed'] ?? json['isCompleted'] ?? false,
      createdAt: _parseDate(json['createdAt']),
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? completed,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    final parsed = DateTime.tryParse(value.toString());
    return parsed;
  }
}
