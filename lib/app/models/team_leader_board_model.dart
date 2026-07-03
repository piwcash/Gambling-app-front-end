class TeamLeaderBoardModel {
  int? status;
  String? message;
  List<Data>? data;

  TeamLeaderBoardModel({this.status, this.message, this.data});

  TeamLeaderBoardModel.fromJson(Map<String, dynamic> json) {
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
  int? userId;
  String? name;
  String? image;
  Team? team;
  String? voteType;
  String? status;
  int? points;

  Data({
    this.userId,
    this.name,
    this.image,
    this.team,
    this.voteType,
    this.status,
    this.points,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    name = json['name'];
    image = json['image'];
    team = json['team'] != null ? Team.fromJson(json['team']) : null;
    voteType = json['vote_type'];
    status = json['status'];
    points = json['points'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = this.userId;
    data['name'] = this.name;
    data['image'] = this.image;
    if (this.team != null) {
      data['team'] = this.team!.toJson();
    }
    data['vote_type'] = this.voteType;
    data['status'] = this.status;
    data['points'] = this.points;
    return data;
  }
}

class Team {
  int? id;
  int? sportmonksId;
  String? name;
  String? shortCode;
  String? imagePath;
  String? createdAt;
  String? updatedAt;

  Team({
    this.id,
    this.sportmonksId,
    this.name,
    this.shortCode,
    this.imagePath,
    this.createdAt,
    this.updatedAt,
  });

  Team.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sportmonksId = json['sportmonks_id'];
    name = json['name'];
    shortCode = json['short_code'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['sportmonks_id'] = this.sportmonksId;
    data['name'] = this.name;
    data['short_code'] = this.shortCode;
    data['image_path'] = this.imagePath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
