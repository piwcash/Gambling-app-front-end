class StatisticModel {
  bool? status;
  String? message;
  List<Data>? data;

  StatisticModel({this.status, this.message, this.data});

  StatisticModel.fromJson(Map<String, dynamic> json) {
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
  int? fixtureId;
  int? participantId;
  int? typeId;
  String? location;
  String? value;
  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.fixtureId,
    this.participantId,
    this.typeId,
    this.location,
    this.value,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fixtureId = json['fixture_id'];
    participantId = json['participant_id'];
    typeId = json['type_id'];
    location = json['location'];
    value = json['value'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['fixture_id'] = this.fixtureId;
    data['participant_id'] = this.participantId;
    data['type_id'] = this.typeId;
    data['location'] = this.location;
    data['value'] = this.value;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
