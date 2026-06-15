class StandingModel {
  bool? status;
  String? message;
  List<Data>? data;

  StandingModel({this.status, this.message, this.data});

  StandingModel.fromJson(Map<String, dynamic> json) {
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
  int? leagueId;
  int? teamId;
  int? position;
  int? played;
  int? won;
  int? drawn;
  int? lost;
  int? goalsFor;
  int? goalsAgainst;
  int? points;
  String? createdAt;
  String? updatedAt;
  League? league;
  League? team;

  Data({
    this.id,
    this.leagueId,
    this.teamId,
    this.position,
    this.played,
    this.won,
    this.drawn,
    this.lost,
    this.goalsFor,
    this.goalsAgainst,
    this.points,
    this.createdAt,
    this.updatedAt,
    this.league,
    this.team,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leagueId = json['league_id'];
    teamId = json['team_id'];
    position = json['position'];
    played = json['played'];
    won = json['won'];
    drawn = json['drawn'];
    lost = json['lost'];
    goalsFor = json['goals_for'];
    goalsAgainst = json['goals_against'];
    points = json['points'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    league = json['league'] != null ? League.fromJson(json['league']) : null;
    team = json['team'] != null ? League.fromJson(json['team']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['league_id'] = this.leagueId;
    data['team_id'] = this.teamId;
    data['position'] = this.position;
    data['played'] = this.played;
    data['won'] = this.won;
    data['drawn'] = this.drawn;
    data['lost'] = this.lost;
    data['goals_for'] = this.goalsFor;
    data['goals_against'] = this.goalsAgainst;
    data['points'] = this.points;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.league != null) {
      data['league'] = this.league!.toJson();
    }
    if (this.team != null) {
      data['team'] = this.team!.toJson();
    }
    return data;
  }
}

class League {
  int? id;
  String? name;
  String? imagePath;
  String? shortCode;

  League({this.id, this.name, this.imagePath, this.shortCode});

  League.fromJson(Map<String, dynamic> json) {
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
