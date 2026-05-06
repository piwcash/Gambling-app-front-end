class QuestiongListingModel {
  int? status;
  String? message;
  List<Data>? data;

  QuestiongListingModel({this.status, this.message, this.data});

  QuestiongListingModel.fromJson(Map<String, dynamic> json) {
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
  int? userId;
  String? question;
  String? category;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? isLike;
  int? likesCount;
  User? user;

  Data({
    this.id,
    this.userId,
    this.question,
    this.category,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.isLike,
    this.likesCount,
    this.user,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    question = json['question'];
    category = json['category'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isLike = json['is_like'];
    likesCount = json['likes_count'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['question'] = this.question;
    data['category'] = this.category;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['is_like'] = this.isLike;
    data['likes_count'] = this.likesCount;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? email;
  String? fullName;
  String? photo;
  int? status;

  User({this.id, this.email, this.fullName, this.photo, this.status});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    fullName = json['full_name'];
    photo = json['photo'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['email'] = this.email;
    data['full_name'] = this.fullName;
    data['photo'] = this.photo;
    data['status'] = this.status;
    return data;
  }
}
