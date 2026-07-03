class PlayerListModel {
  int? status;
  String? message;
  Data? data;

  PlayerListModel({this.status, this.message, this.data});

  PlayerListModel.fromJson(Map<String, dynamic> json) {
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
  int? fixtureId;
  HomeTeam? homeTeam;
  HomeTeam? awayTeam;
  List<Players>? players;

  Data({this.fixtureId, this.homeTeam, this.awayTeam, this.players});

  Data.fromJson(Map<String, dynamic> json) {
    fixtureId = json['fixture_id'];
    homeTeam = json['home_team'] != null
        ? HomeTeam.fromJson(json['home_team'])
        : null;
    awayTeam = json['away_team'] != null
        ? HomeTeam.fromJson(json['away_team'])
        : null;
    if (json['players'] != null) {
      players = <Players>[];
      json['players'].forEach((v) {
        players!.add(Players.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fixture_id'] = this.fixtureId;
    if (this.homeTeam != null) {
      data['home_team'] = this.homeTeam!.toJson();
    }
    if (this.awayTeam != null) {
      data['away_team'] = this.awayTeam!.toJson();
    }
    if (this.players != null) {
      data['players'] = this.players!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HomeTeam {
  int? id;
  String? name;
  String? shortCode;
  String? imagePath;

  HomeTeam({this.id, this.name, this.shortCode, this.imagePath});

  HomeTeam.fromJson(Map<String, dynamic> json) {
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

class Players {
  int? id;
  dynamic fixtureId;
  dynamic teamId;
  dynamic playerId;
  dynamic jerseyNumber;
  dynamic positionId;
  dynamic lineupType;
  dynamic rating;
  String? stats;
  String? createdAt;
  String? updatedAt;
  HomeTeam? team;
  Player? player;

  Players({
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

  Players.fromJson(Map<String, dynamic> json) {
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
    team = json['team'] != null ? HomeTeam.fromJson(json['team']) : null;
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

class Player {
  int? id;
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
