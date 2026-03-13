class NotificationListModel {
  int? unreadNotificationCount;
  List<Null>? data;
  int? status;
  String? message;

  NotificationListModel({
    this.unreadNotificationCount,
    this.data,
    this.status,
    this.message,
  });

  NotificationListModel.fromJson(Map<String, dynamic> json) {
    unreadNotificationCount = json['unread_notification_count'];
    if (json['data'] != null) {
      data = <Null>[];
      json['data'].forEach((v) {
        // data!.add(Null.fromJson(v));
      });
    }
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['unread_notification_count'] = this.unreadNotificationCount;
    if (this.data != null) {
      // data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}
