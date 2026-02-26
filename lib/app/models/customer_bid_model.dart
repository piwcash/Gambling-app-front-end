class CustomerBidModel {
  List<Data>? data;
  int? status;
  String? message;

  CustomerBidModel({this.data, this.status, this.message});

  CustomerBidModel.fromJson(Map<String, dynamic> json) {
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
  int? projectId;
  int? userId;
  int? bidAmount;
  String? description;
  int? status;
  String? createdAt;
  String? updatedAt;
  User? user;
  Project? project;

  Data({
    this.id,
    this.projectId,
    this.userId,
    this.bidAmount,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.project,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    projectId = json['project_id'];
    userId = json['user_id'];
    bidAmount = json['bid_amount'] ?? "";
    description = json['description'] ?? "";
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    project = json['project'] != null
        ? Project.fromJson(json['project'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['project_id'] = this.projectId;
    data['user_id'] = this.userId;
    data['bid_amount'] = this.bidAmount;
    data['description'] = this.description;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.project != null) {
      data['project'] = this.project!.toJson();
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
    email = json['email'] ?? "";
    fullName = json['full_name'] ?? "";
    photo = json['photo'] ?? "";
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

class Project {
  int? id;
  int? userId;
  String? title;
  String? category;
  String? subcategory;
  String? description;
  String? location;
  String? lat;
  String? long;
  int? minAmount;
  int? maxAmount;
  String? date;
  String? endDate;
  String? deadlineDate;
  int? isDeleted;
  int? status;
  String? createdAt;
  String? updatedAt;

  Project({
    this.id,
    this.userId,
    this.title,
    this.category,
    this.subcategory,
    this.description,
    this.location,
    this.lat,
    this.long,
    this.minAmount,
    this.maxAmount,
    this.date,
    this.endDate,
    this.deadlineDate,
    this.isDeleted,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  Project.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    title = json['title'];
    category = json['category'] ?? "";
    subcategory = json['subcategory'] ?? "";
    description = json['description'] ?? "";
    location = json['location'];
    lat = json['lat'];
    long = json['long'];
    minAmount = json['min_amount'];
    maxAmount = json['max_amount'];
    date = json['date'];
    endDate = json['end_date'];
    deadlineDate = json['deadline_date'];
    isDeleted = json['is_deleted'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['title'] = this.title;
    data['category'] = this.category;
    data['subcategory'] = this.subcategory;
    data['description'] = this.description;
    data['location'] = this.location;
    data['lat'] = this.lat;
    data['long'] = this.long;
    data['min_amount'] = this.minAmount;
    data['max_amount'] = this.maxAmount;
    data['date'] = this.date;
    data['end_date'] = this.endDate;
    data['deadline_date'] = this.deadlineDate;
    data['is_deleted'] = this.isDeleted;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
