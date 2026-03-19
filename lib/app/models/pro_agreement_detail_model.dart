class ProAgreementDetailModel {
  int? status;
  String? message;
  Data? data;

  ProAgreementDetailModel({this.status, this.message, this.data});

  ProAgreementDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? agreementId;
  int? bidId;
  int? projectId;
  int? senderId;
  int? receiverId;
  String? customerName;
  String? customerEmail;
  String? customerLocation;
  String? providerName;
  String? providerEmail;
  String? providerLocation;
  String? title;
  String? category;
  String? subcategory;
  String? description;
  String? location;
  String? lat;
  String? long;
  String? startDate;
  String? endDate;
  String? totalAmount;
  dynamic customerSignature;
  dynamic customerSignedOn;
  dynamic providerSignature;
  dynamic providerSignedOn;
  String? termsConditions;
  int? requestStatus;
  String? createdAt;
  String? updatedAt;
  Project? project;
  SenderUser? senderUser;
  Bid? bid;
  List<Milestones>? milestones;

  Data({
    this.id,
    this.agreementId,
    this.bidId,
    this.projectId,
    this.senderId,
    this.receiverId,
    this.customerName,
    this.customerEmail,
    this.customerLocation,
    this.providerName,
    this.providerEmail,
    this.providerLocation,
    this.title,
    this.category,
    this.subcategory,
    this.description,
    this.location,
    this.lat,
    this.long,
    this.startDate,
    this.endDate,
    this.totalAmount,
    this.customerSignature,
    this.customerSignedOn,
    this.providerSignature,
    this.providerSignedOn,
    this.termsConditions,
    this.requestStatus,
    this.createdAt,
    this.updatedAt,
    this.project,
    this.senderUser,
    this.bid,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    agreementId = json['agreement_id'];
    bidId = json['bid_id'];
    projectId = json['project_id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    customerName = json['customer_name'];
    customerEmail = json['customer_email'];
    customerLocation = json['customer_location'];
    providerName = json['provider_name'];
    providerEmail = json['provider_email'];
    providerLocation = json['provider_location'];
    title = json['title'];
    category = json['category'];
    subcategory = json['subcategory'];
    description = json['description'];
    location = json['location'];
    lat = json['lat'];
    long = json['long'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    totalAmount = json['total_amount'];
    customerSignature = json['customer_signature'];
    customerSignedOn = json['customer_signed_on'];
    providerSignature = json['provider_signature'];
    providerSignedOn = json['provider_signed_on'];
    termsConditions = json['terms_conditions'];
    requestStatus = json['request_status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['milestones'] != null) {
      milestones = <Milestones>[];
      json['milestones'].forEach((v) {
        milestones!.add(Milestones.fromJson(v));
      });
    }
    project = json['project'] != null
        ? Project.fromJson(json['project'])
        : null;
    senderUser = json['sender_user'] != null
        ? SenderUser.fromJson(json['sender_user'])
        : null;
    bid = json['bid'] != null ? Bid.fromJson(json['bid']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['agreement_id'] = this.agreementId;
    data['bid_id'] = this.bidId;
    data['project_id'] = this.projectId;
    data['sender_id'] = this.senderId;
    data['receiver_id'] = this.receiverId;
    data['customer_name'] = this.customerName;
    data['customer_email'] = this.customerEmail;
    data['customer_location'] = this.customerLocation;
    data['provider_name'] = this.providerName;
    data['provider_email'] = this.providerEmail;
    data['provider_location'] = this.providerLocation;
    data['title'] = this.title;
    data['category'] = this.category;
    data['subcategory'] = this.subcategory;
    data['description'] = this.description;
    data['location'] = this.location;
    data['lat'] = this.lat;
    data['long'] = this.long;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['total_amount'] = this.totalAmount;
    data['customer_signature'] = this.customerSignature;
    data['customer_signed_on'] = this.customerSignedOn;
    data['provider_signature'] = this.providerSignature;
    data['provider_signed_on'] = this.providerSignedOn;
    data['terms_conditions'] = this.termsConditions;
    data['request_status'] = this.requestStatus;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.milestones != null) {
      data['milestones'] = this.milestones!.map((v) => v.toJson()).toList();
    }
    if (this.project != null) {
      data['project'] = this.project!.toJson();
    }
    if (this.senderUser != null) {
      data['sender_user'] = this.senderUser!.toJson();
    }
    if (this.bid != null) {
      data['bid'] = this.bid!.toJson();
    }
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

class SenderUser {
  int? id;
  String? email;
  String? fullName;
  String? photo;
  int? status;

  SenderUser({this.id, this.email, this.fullName, this.photo, this.status});

  SenderUser.fromJson(Map<String, dynamic> json) {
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

class Bid {
  int? id;
  int? projectId;
  int? userId;
  int? bidAmount;
  String? description;
  int? status;
  String? createdAt;
  String? updatedAt;

  Bid({
    this.id,
    this.projectId,
    this.userId,
    this.bidAmount,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  Bid.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    projectId = json['project_id'];
    userId = json['user_id'];
    bidAmount = json['bid_amount'];
    description = json['description'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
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
    return data;
  }
}

class Milestones {
  int? id;
  int? aID;
  String? milestoneDescription;
  String? amount;
  Null paymentReleasedOn;
  int? releaseRequest;
  int? paymentStatus;
  String? createdAt;
  String? updatedAt;

  Milestones({
    this.id,
    this.aID,
    this.milestoneDescription,
    this.amount,
    this.paymentReleasedOn,
    this.releaseRequest,
    this.paymentStatus,
    this.createdAt,
    this.updatedAt,
  });

  Milestones.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    aID = json['AID'];
    milestoneDescription = json['milestone_description'];
    amount = json['amount'];
    paymentReleasedOn = json['payment_released_on'];
    releaseRequest = json['release_request'];
    paymentStatus = json['payment_status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['AID'] = this.aID;
    data['milestone_description'] = this.milestoneDescription;
    data['amount'] = this.amount;
    data['payment_released_on'] = this.paymentReleasedOn;
    data['release_request'] = this.releaseRequest;
    data['payment_status'] = this.paymentStatus;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
