class RecentChatRequestModel {
  int? status;
  String? message;
  List<Data>? data;

  RecentChatRequestModel({this.status, this.message, this.data});

  RecentChatRequestModel.fromJson(Map<String, dynamic> json) {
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
  dynamic id;
  String? roomID;
  dynamic senderID;
  dynamic receiverID;
  dynamic senderStatus;
  dynamic receiverStatus;
  dynamic status;
  dynamic isRequest;
  dynamic senderDeletedAt;
  dynamic receiverDeletedAt;
  String? createdAt;
  String? updatedAt;
  String? message;
  String? messageType;
  dynamic messageID;
  dynamic fullName;
  dynamic userStatus;
  dynamic isOnline;
  dynamic photo;
  dynamic readStatus;
  dynamic unreadCount;
  dynamic iBlockedUser;
  dynamic userBlockedMe;
  dynamic isBlocked;

  Data({
    this.id,
    this.roomID,
    this.senderID,
    this.receiverID,
    this.senderStatus,
    this.receiverStatus,
    this.status,
    this.isRequest,
    this.senderDeletedAt,
    this.receiverDeletedAt,
    this.createdAt,
    this.updatedAt,
    this.message,
    this.messageType,
    this.messageID,
    this.fullName,
    this.userStatus,
    this.isOnline,
    this.photo,
    this.readStatus,
    this.unreadCount,
    this.iBlockedUser,
    this.userBlockedMe,
    this.isBlocked,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    roomID = json['roomID'];
    senderID = json['senderID'];
    receiverID = json['receiverID'];
    senderStatus = json['senderStatus'];
    receiverStatus = json['receiverStatus'];
    status = json['status'];
    isRequest = json['is_request'];
    senderDeletedAt = json['sender_deleted_at'];
    receiverDeletedAt = json['receiver_deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    message = json['message'];
    messageType = json['messageType'];
    messageID = json['messageID'];
    fullName = json['full_name'];
    userStatus = json['userStatus'];
    isOnline = json['isOnline'];
    photo = json['photo'];
    readStatus = json['readStatus'];
    unreadCount = json['unreadCount'];
    iBlockedUser = json['iBlockedUser'];
    userBlockedMe = json['userBlockedMe'];
    isBlocked = json['isBlocked'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['roomID'] = this.roomID;
    data['senderID'] = this.senderID;
    data['receiverID'] = this.receiverID;
    data['senderStatus'] = this.senderStatus;
    data['receiverStatus'] = this.receiverStatus;
    data['status'] = this.status;
    data['is_request'] = this.isRequest;
    data['sender_deleted_at'] = this.senderDeletedAt;
    data['receiver_deleted_at'] = this.receiverDeletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['message'] = this.message;
    data['messageType'] = this.messageType;
    data['messageID'] = this.messageID;
    data['full_name'] = this.fullName;
    data['userStatus'] = this.userStatus;
    data['isOnline'] = this.isOnline;
    data['photo'] = this.photo;
    data['readStatus'] = this.readStatus;
    data['unreadCount'] = this.unreadCount;
    data['iBlockedUser'] = this.iBlockedUser;
    data['userBlockedMe'] = this.userBlockedMe;
    data['isBlocked'] = this.isBlocked;
    return data;
  }
}
