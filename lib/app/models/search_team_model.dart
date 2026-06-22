class SearchTeamModel {
  int? status;
  String? message;
  List<Data>? data;

  SearchTeamModel({this.status, this.message, this.data});

  SearchTeamModel.fromJson(Map<String, dynamic> json) {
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
  int? sportmonksId;
  String? name;
  String? shortCode;
  String? imagePath;
  int? active;

  Data({
    this.id,
    this.sportmonksId,
    this.name,
    this.shortCode,
    this.imagePath,
    this.active,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sportmonksId = json['sportmonks_id'];
    name = json['name'];
    shortCode = json['short_code'];
    imagePath = json['image_path'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['sportmonks_id'] = this.sportmonksId;
    data['name'] = this.name;
    data['short_code'] = this.shortCode;
    data['image_path'] = this.imagePath;
    data['active'] = this.active;
    return data;
  }
}
