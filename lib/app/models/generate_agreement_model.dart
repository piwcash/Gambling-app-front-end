class CustomerGenerateAgreementModel {
  int status;
  String message;
  Data data;

  CustomerGenerateAgreementModel({
    required this.status,
    required this.message,
    required this.data,
  });

}

class Data {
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

}
