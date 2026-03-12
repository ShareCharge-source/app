/*
 * @Author: Km Muzahid
 * @Date: 2026-01-17 11:11:15
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';

class NotificationModel {
  final String title;
  final String message;
  final String time;
  final bool isRead;
  final String id;

  NotificationModel({
    required this.title,
    required this.message,
    required this.time,
    required this.isRead,
    required this.id,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
    title: json['title'] ?? 'New Notification!',
    message: json['message'] ?? '',
    time: DateTime.tryParse(json['createdAt'])?.checkTime ?? '',
    isRead: json['isRead'] ?? false,
    id: json['_id'] ?? '',
  );

  NotificationModel copyWith({
    String? title,
    String? message,
    String? time,
    bool? isRead,
    String? id,
  }) {
    return NotificationModel(
      title: title ?? this.title,
      message: message ?? this.message,
      time: time ?? this.time,
      isRead: isRead ?? this.isRead,
      id: id ?? this.id,
    );
  }
}
