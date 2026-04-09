class CartListingModel {
  List<Data>? data;
  int? status;
  String? message;

  CartListingModel({this.data, this.status, this.message});

  CartListingModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? object;
  String? allowRedisplay;
  BillingDetails? billingDetails;
  Card? card;
  int? created;
  String? customer;
  dynamic customerAccount;
  bool? livemode;
  List<dynamic>? metadata;
  List<dynamic>? radarOptions;
  String? type;
  int? isDefault;

  Data({
    this.id,
    this.object,
    this.allowRedisplay,
    this.billingDetails,
    this.card,
    this.created,
    this.customer,
    this.customerAccount,
    this.livemode,
    this.metadata,
    this.radarOptions,
    this.type,
    this.isDefault,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    object = json['object'];
    allowRedisplay = json['allow_redisplay'];
    billingDetails = json['billing_details'] != null
        ? BillingDetails.fromJson(json['billing_details'])
        : null;
    card = json['card'] != null ? Card.fromJson(json['card']) : null;
    created = json['created'];
    customer = json['customer'];
    customerAccount = json['customer_account'];
    livemode = json['livemode'];
    if (json['metadata'] != null) {
      metadata = <Null>[];
      json['metadata'].forEach((v) {});
    }
    if (json['radar_options'] != null) {
      radarOptions = <Null>[];
      json['radar_options'].forEach((v) {});
    }
    type = json['type'];
    isDefault = json['is_default'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['object'] = this.object;
    data['allow_redisplay'] = this.allowRedisplay;
    if (this.billingDetails != null) {
      data['billing_details'] = this.billingDetails!.toJson();
    }
    if (this.card != null) {
      data['card'] = this.card!.toJson();
    }
    data['created'] = this.created;
    data['customer'] = this.customer;
    data['customer_account'] = this.customerAccount;
    data['livemode'] = this.livemode;
    if (this.metadata != null) {}
    if (this.radarOptions != null) {}
    data['type'] = this.type;
    data['is_default'] = this.isDefault;
    return data;
  }
}

class BillingDetails {
  Address? address;
  Null email;
  Null name;
  Null phone;
  Null taxId;

  BillingDetails({this.address, this.email, this.name, this.phone, this.taxId});

  BillingDetails.fromJson(Map<String, dynamic> json) {
    address = json['address'] != null
        ? Address.fromJson(json['address'])
        : null;
    email = json['email'];
    name = json['name'];
    phone = json['phone'];
    taxId = json['tax_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    data['email'] = this.email;
    data['name'] = this.name;
    data['phone'] = this.phone;
    data['tax_id'] = this.taxId;
    return data;
  }
}

class Address {
  Null city;
  String? country;
  Null line1;
  Null line2;
  Null postalCode;
  Null state;

  Address({
    this.city,
    this.country,
    this.line1,
    this.line2,
    this.postalCode,
    this.state,
  });

  Address.fromJson(Map<String, dynamic> json) {
    city = json['city'];
    country = json['country'];
    line1 = json['line1'];
    line2 = json['line2'];
    postalCode = json['postal_code'];
    state = json['state'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['city'] = this.city;
    data['country'] = this.country;
    data['line1'] = this.line1;
    data['line2'] = this.line2;
    data['postal_code'] = this.postalCode;
    data['state'] = this.state;
    return data;
  }
}

class Card {
  String? brand;
  Checks? checks;
  String? country;
  String? displayBrand;
  int? expMonth;
  int? expYear;
  String? fingerprint;
  String? funding;
  Null generatedFrom;
  String? last4;
  Networks? networks;
  String? regulatedStatus;
  ThreeDSecureUsage? threeDSecureUsage;
  Null wallet;

  Card({
    this.brand,
    this.checks,
    this.country,
    this.displayBrand,
    this.expMonth,
    this.expYear,
    this.fingerprint,
    this.funding,
    this.generatedFrom,
    this.last4,
    this.networks,
    this.regulatedStatus,
    this.threeDSecureUsage,
    this.wallet,
  });

  Card.fromJson(Map<String, dynamic> json) {
    brand = json['brand'];
    checks = json['checks'] != null ? Checks.fromJson(json['checks']) : null;
    country = json['country'];
    displayBrand = json['display_brand'];
    expMonth = json['exp_month'];
    expYear = json['exp_year'];
    fingerprint = json['fingerprint'];
    funding = json['funding'];
    generatedFrom = json['generated_from'];
    last4 = json['last4'];
    networks = json['networks'] != null
        ? Networks.fromJson(json['networks'])
        : null;
    regulatedStatus = json['regulated_status'];
    threeDSecureUsage = json['three_d_secure_usage'] != null
        ? ThreeDSecureUsage.fromJson(json['three_d_secure_usage'])
        : null;
    wallet = json['wallet'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['brand'] = this.brand;
    if (this.checks != null) {
      data['checks'] = this.checks!.toJson();
    }
    data['country'] = this.country;
    data['display_brand'] = this.displayBrand;
    data['exp_month'] = this.expMonth;
    data['exp_year'] = this.expYear;
    data['fingerprint'] = this.fingerprint;
    data['funding'] = this.funding;
    data['generated_from'] = this.generatedFrom;
    data['last4'] = this.last4;
    if (this.networks != null) {
      data['networks'] = this.networks!.toJson();
    }
    data['regulated_status'] = this.regulatedStatus;
    if (this.threeDSecureUsage != null) {
      data['three_d_secure_usage'] = this.threeDSecureUsage!.toJson();
    }
    data['wallet'] = this.wallet;
    return data;
  }
}

class Checks {
  Null addressLine1Check;
  Null addressPostalCodeCheck;
  String? cvcCheck;

  Checks({this.addressLine1Check, this.addressPostalCodeCheck, this.cvcCheck});

  Checks.fromJson(Map<String, dynamic> json) {
    addressLine1Check = json['address_line1_check'];
    addressPostalCodeCheck = json['address_postal_code_check'];
    cvcCheck = json['cvc_check'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['address_line1_check'] = this.addressLine1Check;
    data['address_postal_code_check'] = this.addressPostalCodeCheck;
    data['cvc_check'] = this.cvcCheck;
    return data;
  }
}

class Networks {
  List<String>? available;
  Null preferred;

  Networks({this.available, this.preferred});

  Networks.fromJson(Map<String, dynamic> json) {
    available = json['available'].cast<String>();
    preferred = json['preferred'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['available'] = this.available;
    data['preferred'] = this.preferred;
    return data;
  }
}

class ThreeDSecureUsage {
  bool? supported;

  ThreeDSecureUsage({this.supported});

  ThreeDSecureUsage.fromJson(Map<String, dynamic> json) {
    supported = json['supported'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['supported'] = this.supported;
    return data;
  }
}
