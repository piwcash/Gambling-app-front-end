class PlayerDetailModel {
  int? status;
  String? message;
  Data? data;

  PlayerDetailModel({this.status, this.message, this.data});

  PlayerDetailModel.fromJson(Map<String, dynamic> json) {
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
  String? fixtureId;
  String? voteType;
  String? voteLabel;
  dynamic voteCount;
  dynamic rank;
  dynamic userBalance;
  dynamic voteCost;
  Team? team;
  Player? player;

  Data({
    this.fixtureId,
    this.voteType,
    this.voteLabel,
    this.voteCount,
    this.rank,
    this.userBalance,
    this.voteCost,
    this.team,
    this.player,
  });

  Data.fromJson(Map<String, dynamic> json) {
    fixtureId = json['fixture_id'];
    voteType = json['vote_type'];
    voteLabel = json['vote_label'];
    voteCount = json['vote_count'];
    rank = json['rank'];
    userBalance = json['user_balance'];
    voteCost = json['vote_cost'];
    team = json['team'] != null ? Team.fromJson(json['team']) : null;
    player = json['player'] != null ? Player.fromJson(json['player']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fixture_id'] = this.fixtureId;
    data['vote_type'] = this.voteType;
    data['vote_label'] = this.voteLabel;
    data['vote_count'] = this.voteCount;
    data['rank'] = this.rank;
    data['user_balance'] = this.userBalance;
    data['vote_cost'] = this.voteCost;
    if (this.team != null) {
      data['team'] = this.team!.toJson();
    }
    if (this.player != null) {
      data['player'] = this.player!.toJson();
    }
    return data;
  }
}

class Team {
  dynamic id;
  String? name;
  String? shortCode;
  String? imagePath;

  Team({this.id, this.name, this.shortCode, this.imagePath});

  Team.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortCode = json['short_code'];
    imagePath = json['image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['short_code'] = this.shortCode;
    data['image_path'] = this.imagePath;
    return data;
  }
}

class Player {
  dynamic id;
  String? name;
  String? displayName;
  String? imagePath;
  dynamic positionId;

  Player({
    this.id,
    this.name,
    this.displayName,
    this.imagePath,
    this.positionId,
  });

  Player.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    displayName = json['display_name'];
    imagePath = json['image_path'];
    positionId = json['position_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['display_name'] = this.displayName;
    data['image_path'] = this.imagePath;
    data['position_id'] = this.positionId;
    return data;
  }
}
