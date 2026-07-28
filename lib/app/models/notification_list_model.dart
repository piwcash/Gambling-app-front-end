class NotificationListModel {
  int? status;
  String? message;
  List<Data>? data;

  NotificationListModel({this.status, this.message, this.data});

  NotificationListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  dynamic senderId;
  int? receiverId;
  String? type;
  String? title;
  String? message;
  Datas? data;
  bool? isRead;
  String? readAt;
  String? createdAt;
  String? updatedAt;
  dynamic sender;

  Data({
    this.id,
    this.senderId,
    this.receiverId,
    this.type,
    this.title,
    this.message,
    this.data,
    this.isRead,
    this.readAt,
    this.createdAt,
    this.updatedAt,
    this.sender,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    type = json['type'];
    title = json['title'];
    message = json['message'];
    data = json['data'] != null ? Datas.fromJson(json['data']) : null;
    isRead = json['is_read'];
    readAt = json['read_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    sender = json['sender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['sender_id'] = this.senderId;
    data['receiver_id'] = this.receiverId;
    data['type'] = this.type;
    data['title'] = this.title;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['is_read'] = this.isRead;
    data['read_at'] = this.readAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['sender'] = this.sender;
    return data;
  }
}

class Datas {
  int? adminId;

  Datas({this.adminId});

  Datas.fromJson(Map<String, dynamic> json) {
    adminId = json['admin_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['admin_id'] = this.adminId;
    return data;
  }
}
