class NotificationModel {
  final String id;
  final String title;
  final String time;
  final String type; // 'warning' or 'success'

  NotificationModel({
    required this.id,
    required this.title,
    required this.time,
    required this.type,
  });

  // Copy with method for immutability
  NotificationModel copyWith({
    String? id,
    String? title,
    String? time,
    String? type,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      type: type ?? this.type,
    );
  }
}
