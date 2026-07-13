class ProfileModel {
  int? status;
  String? message;
  Data? data;

  ProfileModel({this.status, this.message, this.data});

  ProfileModel.fromJson(Map<String, dynamic> json) {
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
  String? fullName;
  String? email;
  dynamic socialId;
  dynamic socialType;
  String? profilePhoto;
  String? country;
  String? tokens;
  String? phoneNumber;
  int? isNotification;
  dynamic deviceType;
  dynamic deviceToken;
  String? step;
  dynamic emailVerifiedAt;
  int? isTermConditionAccepted;
  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.fullName,
    this.email,
    this.socialId,
    this.socialType,
    this.profilePhoto,
    this.country,
    this.phoneNumber,
    this.isNotification,
    this.deviceType,
    this.deviceToken,
    this.step,
    this.emailVerifiedAt,
    this.isTermConditionAccepted,
    this.createdAt,
    this.updatedAt,
    this.tokens,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    email = json['email'];
    socialId = json['social_id'];
    socialType = json['social_type'];
    profilePhoto = json['profile_photo'];
    tokens = json["tokens"];
    country = json['country'];
    phoneNumber = json['phone_number'];
    isNotification = json['is_notification'];
    deviceType = json['device_type'];
    deviceToken = json['device_token'];
    step = json['step'];
    emailVerifiedAt = json['email_verified_at'];
    isTermConditionAccepted = json['is_term_condition_accepted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['social_id'] = this.socialId;
    data['social_type'] = this.socialType;
    data['profile_photo'] = this.profilePhoto;
    data['tokens'] = this.tokens;
    data['country'] = this.country;
    data['phone_number'] = this.phoneNumber;
    data['is_notification'] = this.isNotification;
    data['device_type'] = this.deviceType;
    data['device_token'] = this.deviceToken;
    data['step'] = this.step;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['is_term_condition_accepted'] = this.isTermConditionAccepted;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
