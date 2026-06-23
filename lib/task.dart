class Task {
  String id;
  String title;
  bool isCompleted;
  DateTime? deadline;  // New field for deadline

  Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.deadline,  // New parameter for deadline
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      'deadline': deadline?.toIso8601String(),  // Convert DateTime to ISO8601 string
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['task_id'].toString(),
      title: json['title'],
      isCompleted: json['is_completed'] == 1,
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'])
          : null,  // Convert string back to DateTime
    );
  }
}
