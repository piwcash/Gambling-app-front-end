class CardListingModel {
  int? status;
  String? message;
  List<Data>? data;

  CardListingModel({this.status, this.message, this.data});

  CardListingModel.fromJson(Map<String, dynamic> json) {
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
  String? paymentMethodId;
  String? stripePaymentMethodId;
  String? cardholderName;
  String? brand;
  String? lastFour;
  String? expiryMonth;
  String? expiryYear;
  bool? isDefault;
  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.userId,
    this.paymentMethodId,
    this.stripePaymentMethodId,
    this.cardholderName,
    this.brand,
    this.lastFour,
    this.expiryMonth,
    this.expiryYear,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    paymentMethodId = json['payment_method_id'];
    stripePaymentMethodId =
        json['stripe_payment_method_id'] ?? json['payment_method_id'];
    cardholderName = json['cardholder_name'];
    brand = json['brand'];
    lastFour = json['last_four']?.toString();
    expiryMonth = json['expiry_month']?.toString();
    expiryYear = json['expiry_year']?.toString();
    isDefault = _boolFromJson(json['is_default']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['payment_method_id'] = this.paymentMethodId;
    data['stripe_payment_method_id'] = this.stripePaymentMethodId;
    data['cardholder_name'] = this.cardholderName;
    data['brand'] = this.brand;
    data['last_four'] = this.lastFour;
    data['expiry_month'] = this.expiryMonth;
    data['expiry_year'] = this.expiryYear;
    data['is_default'] = this.isDefault;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }

  bool? _boolFromJson(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value == 1;
    if (value is String) {
      final normalizedValue = value.toLowerCase().trim();
      if (normalizedValue == 'true' || normalizedValue == '1') return true;
      if (normalizedValue == 'false' || normalizedValue == '0') return false;
    }
    return null;
  }
}
