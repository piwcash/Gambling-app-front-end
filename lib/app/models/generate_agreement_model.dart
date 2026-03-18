import 'dart:convert';

GenerateAgreement generateAgreementFromJson(String str) =>
    GenerateAgreement.fromJson(json.decode(str));

String generateAgreementToJson(GenerateAgreement data) =>
    json.encode(data.toJson());

class GenerateAgreement {
  int status;
  String message;
  Data data;

  GenerateAgreement({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GenerateAgreement.fromJson(Map<String, dynamic> json) =>
      GenerateAgreement(
        status: json["status"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

class Data {
  int id;
  String agreementId;
  int bidId;
  int projectId;
  int senderId;
  int receiverId;
  dynamic customerName;
  String customerEmail;
  dynamic customerLocation;
  String providerName;
  String providerEmail;
  String providerLocation;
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

  Data({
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

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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
    "start_date":
        "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
    "end_date":
        "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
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
