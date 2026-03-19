import '../modules/customer/customer_more/customer_payment/payment_milstone_widget.dart';

class CustomerGenerateAgreementModel {
  int? status;
  String? message;
  Data? data;

  CustomerGenerateAgreementModel({this.status, this.message, this.data});

  CustomerGenerateAgreementModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
  List<MilestoneData>? milestones;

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
    this.milestones,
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
      milestones = <MilestoneData>[];
      json['milestones'].forEach((v) {
        milestones!.add(MilestoneData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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

    return data;
  }
}


class MilestoneData {
  String? milestoneDescription;
  String? amount;

  MilestoneData({this.milestoneDescription, this.amount});

  MilestoneData.fromJson(Map<String, dynamic> json) {
    milestoneDescription = json['milestone_description'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['milestone_description'] = this.milestoneDescription;
    data['amount'] = this.amount;
    return data;
  }
}