class CreateProjectModel {
  Data? data;
  int? status;
  String? message;

  CreateProjectModel({this.data, this.status, this.message});

  CreateProjectModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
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
  String? subcategory;
  String? description;
  String? location;
  String? lat;
  String? long;
  Null? minAmount;
  Null? maxAmount;
  Null? date;
  Null? endDate;
  Null? deadlineDate;
  int? isDeleted;
  int? status;
  String? createdAt;
  String? updatedAt;

  Data({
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

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    title = json['title'];
    category = json['category'];
    subcategory = json['subcategory'];
    description = json['description'];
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
