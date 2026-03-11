class RoomChatModel {
  Data? data;
  int? status;
  String? message;

  RoomChatModel({this.data, this.status, this.message});

  RoomChatModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}

class Data {
  Room? room;
  BlockStatus? blockStatus;
  List<Chat>? chat;

  Data({this.room, this.blockStatus, this.chat});

  Data.fromJson(Map<String, dynamic> json) {
    room = json['room'] != null ? Room.fromJson(json['room']) : null;
    blockStatus = json['block_status'] != null
        ? BlockStatus.fromJson(json['block_status'])
        : null;
    if (json['chat'] != null) {
      chat = <Chat>[];
      json['chat'].forEach((v) {
        chat!.add(Chat.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.room != null) {
      data['room'] = this.room!.toJson();
    }
    if (this.blockStatus != null) {
      data['block_status'] = this.blockStatus!.toJson();
    }
    if (this.chat != null) {
      data['chat'] = this.chat!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Room {
  int? id;
  dynamic roomID;
  int? senderID;
  int? receiverID;
  int? senderStatus;
  int? receiverStatus;
  int? status;
  int? isRequest;
  dynamic senderDeletedAt;
  dynamic receiverDeletedAt;
  dynamic createdAt;
  dynamic updatedAt;

  Room({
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
  });

  Room.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}

class BlockStatus {
  int? iBlockedUser;
  int? userBlockedMe;
  int? isBlocked;

  BlockStatus({this.iBlockedUser, this.userBlockedMe, this.isBlocked});

  BlockStatus.fromJson(Map<String, dynamic> json) {
    iBlockedUser = json['iBlockedUser'];
    userBlockedMe = json['userBlockedMe'];
    isBlocked = json['isBlocked'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['iBlockedUser'] = this.iBlockedUser;
    data['userBlockedMe'] = this.userBlockedMe;
    data['isBlocked'] = this.isBlocked;
    return data;
  }
}

class Chat {
  dynamic id;
  dynamic roomID;
  dynamic senderID;
  dynamic receiverID;
  dynamic message;
  dynamic messageType;
  dynamic deleteBySender;
  dynamic deleteByReceiver;
  dynamic status;
  dynamic createdAt;
  dynamic updatedAt;
  Sender? sender;
  List<Files>? files;

  Chat({
    this.id,
    this.roomID,
    this.senderID,
    this.receiverID,
    this.message,
    this.messageType,
    this.deleteBySender,
    this.deleteByReceiver,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.sender,
    this.files,
  });

  Chat.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    roomID = json['roomID'];
    senderID = json['senderID'];
    receiverID = json['receiverID'];
    message = json['message'];
    messageType = json['messageType'];
    deleteBySender = json['deleteBySender'];
    deleteByReceiver = json['deleteByReceiver'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    sender = json['sender'] != null ? Sender.fromJson(json['sender']) : null;

    if (json['files'] != null) {
      files = <Files>[];
      json['files'].forEach((v) {
        files!.add(Files.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['roomID'] = roomID;
    data['senderID'] = senderID;
    data['receiverID'] = receiverID;
    data['message'] = message;
    data['messageType'] = messageType;
    data['deleteBySender'] = deleteBySender;
    data['deleteByReceiver'] = deleteByReceiver;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    if (sender != null) {
      data['sender'] = sender!.toJson();
    }

    if (files != null) {
      data['files'] = files!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Sender {
  int? id;
  String? fullName;
  String? email;
  String? photo;
  int? status;

  Sender({this.id, this.fullName, this.email, this.photo, this.status});

  Sender.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    email = json['email'];
    photo = json['photo'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['photo'] = this.photo;
    data['status'] = this.status;
    return data;
  }
}

class Files {
  dynamic id;
  dynamic messageID;
  String? file;
  dynamic status;
  String? createdAt;
  String? updatedAt;

  Files({
    this.id,
    this.messageID,
    this.file,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  Files.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    messageID = json['messageID'];
    file = json['file'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['messageID'] = messageID;
    data['file'] = file;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
