import 'dart:convert';

CustomerJobDetailsModel customerJobDetailsModelFromJson(String str) => CustomerJobDetailsModel.fromJson(json.decode(str));

String customerJobDetailsModelToJson(CustomerJobDetailsModel data) => json.encode(data.toJson());

class CustomerJobDetailsModel {
  Data data;
  int status;
  String message;

  CustomerJobDetailsModel({
    required this.data,
    required this.status,
    required this.message,
  });

  factory CustomerJobDetailsModel.fromJson(Map<String, dynamic> json) => CustomerJobDetailsModel(
    data: Data.fromJson(json["data"]),
    status: json["status"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "data": data.toJson(),
    "status": status,
    "message": message,
  };
}

class Data {
  int id;
  int userId;
  String title;
  String category;
  String subcategory;
  String description;
  String location;
  String lat;
  String long;
  dynamic minAmount;
  dynamic maxAmount;
  DateTime date;
  dynamic endDate;
  DateTime deadlineDate;
  int isDeleted;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  int bidsCount;
  List<dynamic> files;
  List<Bid> bids;

  Data({
    required this.id,
    required this.userId,
    required this.title,
    required this.category,
    required this.subcategory,
    required this.description,
    required this.location,
    required this.lat,
    required this.long,
    required this.minAmount,
    required this.maxAmount,
    required this.date,
    required this.endDate,
    required this.deadlineDate,
    required this.isDeleted,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.bidsCount,
    required this.files,
    required this.bids,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    userId: json["user_id"],
    title: json["title"],
    category: json["category"],
    subcategory: json["subcategory"],
    description: json["description"],
    location: json["location"],
    lat: json["lat"],
    long: json["long"],
    minAmount: json["min_amount"],
    maxAmount: json["max_amount"],
    date: DateTime.parse(json["date"]),
    endDate: json["end_date"],
    deadlineDate:DateTime.parse(json["deadline_date"]),
    isDeleted: json["is_deleted"],
    status: json["status"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    bidsCount: json["bids_count"],
    files: List<dynamic>.from(json["files"].map((x) => x)),
    bids: List<Bid>.from(json["bids"].map((x) => Bid.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "title": title,
    "category": category,
    "subcategory": subcategory,
    "description": description,
    "location": location,
    "lat": lat,
    "long": long,
    "min_amount": minAmount,
    "max_amount": maxAmount,
    "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
    "end_date": endDate,
    "deadline_date": deadlineDate,
    "is_deleted": isDeleted,
    "status": status,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "bids_count": bidsCount,
    "files": List<dynamic>.from(files.map((x) => x)),
    "bids": List<dynamic>.from(bids.map((x) => x.toJson())),
  };
}

class Bid {
  int id;
  int projectId;
  int userId;
  int bidAmount;
  String description;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  int agreementsCount;
  String agreementButtonStatus;
  User user;
  List<Agreement> agreements;

  Bid({
    required this.id,
    required this.projectId,
    required this.userId,
    required this.bidAmount,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.agreementsCount,
    required this.agreementButtonStatus,
    required this.user,
    required this.agreements,
  });

  factory Bid.fromJson(Map<String, dynamic> json) => Bid(
    id: json["id"],
    projectId: json["project_id"],
    userId: json["user_id"],
    bidAmount: json["bid_amount"],
    description: json["description"],
    status: json["status"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    agreementsCount: json["agreements_count"],
    agreementButtonStatus: json["agreement_button_status"],
    user: User.fromJson(json["user"]),
    agreements: List<Agreement>.from(json["agreements"].map((x) => Agreement.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "project_id": projectId,
    "user_id": userId,
    "bid_amount": bidAmount,
    "description": description,
    "status": status,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "agreements_count": agreementsCount,
    "agreement_button_status": agreementButtonStatus,
    "user": user.toJson(),
    "agreements": List<dynamic>.from(agreements.map((x) => x.toJson())),
  };
}

class Agreement {
  int id;
  String agreementId;
  int bidId;
  int projectId;
  int senderId;
  int receiverId;
  String customerName;
  String customerEmail;
  String customerLocation;
  String providerName;
  String providerEmail;
  dynamic providerLocation;
  String title;
  String category;
  String subcategory;
  String description;
  String location;
  String lat;
  String long;
  DateTime startDate;
  DateTime endDate;
  String totalAmount;
  dynamic customerSignature;
  dynamic customerSignedOn;
  dynamic providerSignature;
  dynamic providerSignedOn;
  String termsConditions;
  int requestStatus;
  DateTime createdAt;
  DateTime updatedAt;

  Agreement({
    required this.id,
    required this.agreementId,
    required this.bidId,
    required this.projectId,
    required this.senderId,
    required this.receiverId,
    required this.customerName,
    required this.customerEmail,
    required this.customerLocation,
    required this.providerName,
    required this.providerEmail,
    required this.providerLocation,
    required this.title,
    required this.category,
    required this.subcategory,
    required this.description,
    required this.location,
    required this.lat,
    required this.long,
    required this.startDate,
    required this.endDate,
    required this.totalAmount,
    required this.customerSignature,
    required this.customerSignedOn,
    required this.providerSignature,
    required this.providerSignedOn,
    required this.termsConditions,
    required this.requestStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Agreement.fromJson(Map<String, dynamic> json) => Agreement(
    id: json["id"],
    agreementId: json["agreement_id"],
    bidId: json["bid_id"],
    projectId: json["project_id"],
    senderId: json["sender_id"],
    receiverId: json["receiver_id"],
    customerName: json["customer_name"],
    customerEmail: json["customer_email"],
    customerLocation: json["customer_location"],
    providerName: json["provider_name"],
    providerEmail: json["provider_email"],
    providerLocation: json["provider_location"],
    title: json["title"],
    category: json["category"],
    subcategory: json["subcategory"],
    description: json["description"],
    location: json["location"],
    lat: json["lat"],
    long: json["long"],
    startDate: DateTime.parse(json["start_date"]),
    endDate: DateTime.parse(json["end_date"]),
    totalAmount: json["total_amount"],
    customerSignature: json["customer_signature"],
    customerSignedOn: json["customer_signed_on"],
    providerSignature: json["provider_signature"],
    providerSignedOn: json["provider_signed_on"],
    termsConditions: json["terms_conditions"],
    requestStatus: json["request_status"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "agreement_id": agreementId,
    "bid_id": bidId,
    "project_id": projectId,
    "sender_id": senderId,
    "receiver_id": receiverId,
    "customer_name": customerName,
    "customer_email": customerEmail,
    "customer_location": customerLocation,
    "provider_name": providerName,
    "provider_email": providerEmail,
    "provider_location": providerLocation,
    "title": title,
    "category": category,
    "subcategory": subcategory,
    "description": description,
    "location": location,
    "lat": lat,
    "long": long,
    "start_date": "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
    "end_date": "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
    "total_amount": totalAmount,
    "customer_signature": customerSignature,
    "customer_signed_on": customerSignedOn,
    "provider_signature": providerSignature,
    "provider_signed_on": providerSignedOn,
    "terms_conditions": termsConditions,
    "request_status": requestStatus,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

class User {
  int id;
  String email;
  String fullName;
  String photo;
  int status;

  User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.photo,
    required this.status,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    email: json["email"],
    fullName: json["full_name"],
    photo: json["photo"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "full_name": fullName,
    "photo": photo,
    "status": status,
  };
}
