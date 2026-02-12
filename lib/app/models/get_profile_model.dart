class GetProfileModel {
  Data? data;
  int? status;
  String? message;

  GetProfileModel({this.data, this.status, this.message});

  GetProfileModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
  dynamic fullName;
  String? email;
  dynamic socialId;
  dynamic socialType;
  dynamic deletedEmail;
  dynamic deletedSocialId;
  int? isVerify;
  String? role;
  int? verificationRequest;
  String? deviceType;
  dynamic deviceToken;
  dynamic mobile;
  dynamic businessName;
  int? hourlyRate;
  dynamic location;
  dynamic lat;
  dynamic long;
  dynamic addressLine1;
  dynamic addressLine2;
  dynamic city;
  dynamic state;
  dynamic country;
  dynamic postalCode;
  dynamic dob;
  dynamic photo;
  dynamic frontPhoto;
  dynamic backPhoto;
  dynamic experience;
  dynamic bio;
  int? emailAlerts;
  int? isAvailable;
  String? chatToken;
  String? isOnline;
  dynamic stripeAccountID;
  String? customerID;
  int? step;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? isBankAccount;
  List<dynamic>? specialization;
  List<dynamic>? documents;

  Data({
    this.id,
    this.fullName,
    this.email,
    this.socialId,
    this.socialType,
    this.deletedEmail,
    this.deletedSocialId,
    this.isVerify,
    this.role,
    this.verificationRequest,
    this.deviceType,
    this.deviceToken,
    this.mobile,
    this.businessName,
    this.hourlyRate,
    this.location,
    this.lat,
    this.long,
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.country,
    this.postalCode,
    this.dob,
    this.photo,
    this.frontPhoto,
    this.backPhoto,
    this.experience,
    this.bio,
    this.emailAlerts,
    this.isAvailable,
    this.chatToken,
    this.isOnline,
    this.stripeAccountID,
    this.customerID,
    this.step,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.isBankAccount,
    this.specialization,
    this.documents,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'] ?? "";
    email = json['email'] ?? "";
    socialId = json['social_id'];
    socialType = json['social_type'];
    deletedEmail = json['deleted_email'];
    deletedSocialId = json['deleted_social_id'];
    isVerify = json['is_verify'];
    role = json['role'];
    verificationRequest = json['verification_request'];
    deviceType = json['device_type'];
    deviceToken = json['device_token'];
    mobile = json['mobile'];
    businessName = json['business_name'];
    hourlyRate = json['hourly_rate'];
    location = json['location'];
    lat = json['lat'];
    long = json['long'];
    addressLine1 = json['address_line_1'];
    addressLine2 = json['address_line_2'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    postalCode = json['postal_code'];
    dob = json['dob'];
    photo = json['photo'];
    frontPhoto = json['front_photo'];
    backPhoto = json['back_photo'];
    experience = json['experience'];
    bio = json['bio'];
    emailAlerts = json['email_alerts'];
    isAvailable = json['is_available'];
    chatToken = json['chatToken'];
    isOnline = json['isOnline'];
    stripeAccountID = json['stripeAccountID'];
    customerID = json['customerID'];
    step = json['step'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isBankAccount = json['is_bank_account'];
    specialization = json['specialization'] != null
        ? List<dynamic>.from(json['specialization'])
        : [];

    documents = json['documents'] != null
        ? List<dynamic>.from(json['documents'])
        : [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['social_id'] = this.socialId;
    data['social_type'] = this.socialType;
    data['deleted_email'] = this.deletedEmail;
    data['deleted_social_id'] = this.deletedSocialId;
    data['is_verify'] = this.isVerify;
    data['role'] = this.role;
    data['verification_request'] = this.verificationRequest;
    data['device_type'] = this.deviceType;
    data['device_token'] = this.deviceToken;
    data['mobile'] = this.mobile;
    data['business_name'] = this.businessName;
    data['hourly_rate'] = this.hourlyRate;
    data['location'] = this.location;
    data['lat'] = this.lat;
    data['long'] = this.long;
    data['address_line_1'] = this.addressLine1;
    data['address_line_2'] = this.addressLine2;
    data['city'] = this.city;
    data['state'] = this.state;
    data['country'] = this.country;
    data['postal_code'] = this.postalCode;
    data['dob'] = this.dob;
    data['photo'] = this.photo;
    data['front_photo'] = this.frontPhoto;
    data['back_photo'] = this.backPhoto;
    data['experience'] = this.experience;
    data['bio'] = this.bio;
    data['email_alerts'] = this.emailAlerts;
    data['is_available'] = this.isAvailable;
    data['chatToken'] = this.chatToken;
    data['isOnline'] = this.isOnline;
    data['stripeAccountID'] = this.stripeAccountID;
    data['customerID'] = this.customerID;
    data['step'] = this.step;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['is_bank_account'] = this.isBankAccount;
    if (this.specialization != null) {
      data['specialization'] = this.specialization!
          .map((v) => v.toJson())
          .toList();
    }
    if (this.documents != null) {
      data['documents'] = this.documents!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
