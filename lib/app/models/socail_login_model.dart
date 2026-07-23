class SocialLoginModel {
  int? status;
  String? message;
  Data? data;
  String? token;

  SocialLoginModel({this.status, this.message, this.data, this.token});

  SocialLoginModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['token'] = this.token;
    return data;
  }
}

class Data {
  String? fullName;
  String? socialId;
  String? socialType;
  String? deviceType;
  dynamic deviceToken;
  int? step;
  String? updatedAt;
  String? createdAt;
  int? id;

  Data({
    this.fullName,
    this.socialId,
    this.socialType,
    this.deviceType,
    this.deviceToken,
    this.step,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  Data.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    socialId = json['social_id'];
    socialType = json['social_type'];
    deviceType = json['device_type'];
    deviceToken = json['device_token'];
    step = json['step'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['full_name'] = this.fullName;
    data['social_id'] = this.socialId;
    data['social_type'] = this.socialType;
    data['device_type'] = this.deviceType;
    data['device_token'] = this.deviceToken;
    data['step'] = this.step;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    return data;
  }
}
