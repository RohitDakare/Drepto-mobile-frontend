enum NotificationType {
  appointment,
  labResult,
  prescription,
  general,
  promotion,
  reminder,
}

extension NotificationTypeExtension on NotificationType {
  String get displayName {
    switch (this) {
      case NotificationType.appointment:
        return 'Appointment';
      case NotificationType.labResult:
        return 'Lab Result';
      case NotificationType.prescription:
        return 'Prescription';
      case NotificationType.general:
        return 'General';
      case NotificationType.promotion:
        return 'Promotion';
      case NotificationType.reminder:
        return 'Reminder';
    }
  }

  String get value {
    return toString().split('.').last;
  }

  static NotificationType fromString(String type) {
    switch (type.toLowerCase()) {
      case 'appointment':
        return NotificationType.appointment;
      case 'labresult':
      case 'lab_result':
        return NotificationType.labResult;
      case 'prescription':
        return NotificationType.prescription;
      case 'general':
        return NotificationType.general;
      case 'promotion':
        return NotificationType.promotion;
      case 'reminder':
        return NotificationType.reminder;
      default:
        return NotificationType.general;
    }
  }
}

class NotificationModel {
  final String? id;
  final String userId;
  final NotificationType type;
  final String title;
  final String message;
  final bool isRead;
  final DateTime? createdAt;
  final String? actionUrl;
  final Map<String, dynamic>? metadata;

  NotificationModel({
    this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.message,
    this.isRead = false,
    this.createdAt,
    this.actionUrl,
    this.metadata,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['_id'] ?? json['id'],
      userId: json['userId'] ?? '',
      type: json['type'] != null
          ? NotificationTypeExtension.fromString(json['type'])
          : NotificationType.general,
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      isRead: json['isRead'] ?? false,
      createdAt:
          json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      actionUrl: json['actionUrl'],
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) '_id': id,
      'userId': userId,
      'type': type.value,
      'title': title,
      'message': message,
      'isRead': isRead,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (actionUrl != null) 'actionUrl': actionUrl,
      if (metadata != null) 'metadata': metadata,
    };
  }

  NotificationModel copyWith({
    String? id,
    String? userId,
    NotificationType? type,
    String? title,
    String? message,
    bool? isRead,
    DateTime? createdAt,
    String? actionUrl,
    Map<String, dynamic>? metadata,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      actionUrl: actionUrl ?? this.actionUrl,
      metadata: metadata ?? this.metadata,
    );
  }
}
