class PlayerLineUpModel {
  bool? status;
  String? message;
  List<Data>? data;

  PlayerLineUpModel({this.status, this.message, this.data});

  PlayerLineUpModel.fromJson(Map<String, dynamic> json) {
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
  int? teamId;
  int? playerId;
  int? jerseyNumber;
  int? positionId;
  int? lineupType;
  dynamic rating;
  String? stats;
  String? createdAt;
  String? updatedAt;
  Team? team;
  Player? player;

  Data({
    this.id,
    this.fixtureId,
    this.teamId,
    this.playerId,
    this.jerseyNumber,
    this.positionId,
    this.lineupType,
    this.rating,
    this.stats,
    this.createdAt,
    this.updatedAt,
    this.team,
    this.player,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fixtureId = json['fixture_id'];
    teamId = json['team_id'];
    playerId = json['player_id'];
    jerseyNumber = json['jersey_number'];
    positionId = json['position_id'];
    lineupType = json['lineup_type'];
    rating = json['rating'];
    stats = json['stats'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    team = json['team'] != null ? Team.fromJson(json['team']) : null;
    player = json['player'] != null ? Player.fromJson(json['player']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['fixture_id'] = this.fixtureId;
    data['team_id'] = this.teamId;
    data['player_id'] = this.playerId;
    data['jersey_number'] = this.jerseyNumber;
    data['position_id'] = this.positionId;
    data['lineup_type'] = this.lineupType;
    data['rating'] = this.rating;
    data['stats'] = this.stats;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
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
  int? id;
  String? name;
  String? imagePath;
  String? shortCode;

  Team({this.id, this.name, this.imagePath, this.shortCode});

  Team.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    imagePath = json['image_path'];
    shortCode = json['short_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['image_path'] = this.imagePath;
    data['short_code'] = this.shortCode;
    return data;
  }
}

class Player {
  int? id;
  String? name;
  String? displayName;
  dynamic imagePath;
  int? positionId;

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
