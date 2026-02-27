class ActiveJobModel {
  List<Data>? data;
  int? totalRecords;
  int? status;
  String? message;

  ActiveJobModel({this.data, this.totalRecords, this.status, this.message});

  ActiveJobModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalRecords = json['total_records'];
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['total_records'] = this.totalRecords;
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
  int? minAmount;
  int? maxAmount;
  String? date;
  String? endDate;
  String? deadlineDate;
  int? isDeleted;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? bidsCount;
  List<Files>? files;

  Data(
      {this.id,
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
        this.bidsCount,
        this.files});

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
    bidsCount = json['bids_count'];
    if (json['files'] != null) {
      files = <Files>[];
      json['files'].forEach((v) {
        files!.add(new Files.fromJson(v));
      });
    }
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
    data['bids_count'] = this.bidsCount;
    if (this.files != null) {
      data['files'] = this.files!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Files {
  int? id;
  int? projectId;
  String? file;
  String? type;
  int? status;
  String? createdAt;
  String? updatedAt;

  Files(
      {this.id,
        this.projectId,
        this.file,
        this.type,
        this.status,
        this.createdAt,
        this.updatedAt});

  Files.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    projectId = json['project_id'];
    file = json['file'];
    type = json['type'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['project_id'] = this.projectId;
    data['file'] = this.file;
    data['type'] = this.type;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
