class ProPostListingModel {
  List<Data>? data;
  int? status;
  String? message;

  ProPostListingModel({this.data, this.status, this.message});

  ProPostListingModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}

class Data {
  int? id;
  int? userId;
  String? title;
  String? category;
  String? amount;
  String? completeAt;
  String? location;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? isLike;
  int? likesCount;
  List<Files>? files;
  User? user;

  Data({
    this.id,
    this.userId,
    this.title,
    this.category,
    this.amount,
    this.completeAt,
    this.status,
    this.location,
    this.createdAt,
    this.updatedAt,
    this.likesCount,
    this.isLike,
    this.files,
    this.user,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    title = json['title'];
    category = json['category'];
    amount = json['amount'];
    completeAt = json['complete_at'];
    status = json['status'];
    createdAt = json['created_at'];
    location = json["location"];
    updatedAt = json['updated_at'];
    likesCount = json['likes_count'];
    isLike = json["is_like"];
    if (json['files'] != null) {
      files = <Files>[];
      json['files'].forEach((v) {
        files!.add(Files.fromJson(v));
      });
    }
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['title'] = this.title;
    data['category'] = this.category;
    data['amount'] = this.amount;
    data['complete_at'] = this.completeAt;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data["location"] = this.location;
    data['updated_at'] = this.updatedAt;
    data["is_like"] = this.isLike;
    data['likes_count'] = this.likesCount;
    if (this.files != null) {
      data['files'] = this.files!.map((v) => v.toJson()).toList();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class Files {
  int? id;
  int? communityPostId;
  String? file;
  String? createdAt;
  String? updatedAt;

  Files({
    this.id,
    this.communityPostId,
    this.file,
    this.createdAt,
    this.updatedAt,
  });

  Files.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    communityPostId = json['community_post_id'];
    file = json['file'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['community_post_id'] = this.communityPostId;
    data['file'] = this.file;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class User {
  int? id;
  String? email;
  String? fullName;
  String? photo;
  String? location;
  Null lat;
  Null long;
  int? status;

  User({
    this.id,
    this.email,
    this.fullName,
    this.photo,
    this.location,
    this.lat,
    this.long,
    this.status,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    fullName = json['full_name'];
    photo = json['photo'];
    location = json['location'];
    lat = json['lat'];
    long = json['long'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['email'] = this.email;
    data['full_name'] = this.fullName;
    data['photo'] = this.photo;
    data['location'] = this.location;
    data['lat'] = this.lat;
    data['long'] = this.long;
    data['status'] = this.status;
    return data;
  }
}
