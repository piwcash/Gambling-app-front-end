// ignore_for_file: prefer_collection_literals

class PlayerListingBetModel {
  int? status;
  String? message;
  Data? data;

  PlayerListingBetModel({this.status, this.message, this.data});

  PlayerListingBetModel.fromJson(Map<String, dynamic> json) {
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
  int? homeTeamId;
  int? awayTeamId;
  List<HomePlayers>? homePlayers;
  List<AwayPlayers>? awayPlayers;

  Data({this.homeTeamId, this.awayTeamId, this.homePlayers, this.awayPlayers});

  Data.fromJson(Map<String, dynamic> json) {
    homeTeamId = json['home_team_id'];
    awayTeamId = json['away_team_id'];
    if (json['home_players'] != null) {
      homePlayers = <HomePlayers>[];
      json['home_players'].forEach((v) {
        homePlayers!.add(HomePlayers.fromJson(v));
      });
    }
    if (json['away_players'] != null) {
      awayPlayers = <AwayPlayers>[];
      json['away_players'].forEach((v) {
        awayPlayers!.add(AwayPlayers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['home_team_id'] = this.homeTeamId;
    data['away_team_id'] = this.awayTeamId;
    if (this.homePlayers != null) {
      data['home_players'] = this.homePlayers!.map((v) => v.toJson()).toList();
    }
    if (this.awayPlayers != null) {
      data['away_players'] = this.awayPlayers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HomePlayers {
  int? playerId;
  String? name;
  int? jerseyNumber;

  HomePlayers({this.playerId, this.name, this.jerseyNumber});

  HomePlayers.fromJson(Map<String, dynamic> json) {
    playerId = json['player_id'];
    name = json['name'];
    jerseyNumber = json['jersey_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['player_id'] = this.playerId;
    data['name'] = this.name;
    data['jersey_number'] = this.jerseyNumber;
    return data;
  }
}

class AwayPlayers {
  int? playerId;
  String? name;
  int? jerseyNumber;

  AwayPlayers({this.playerId, this.name, this.jerseyNumber});

  AwayPlayers.fromJson(Map<String, dynamic> json) {
    playerId = json['player_id'];
    name = json['name'];
    jerseyNumber = json['jersey_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['player_id'] = this.playerId;
    data['name'] = this.name;
    data['jersey_number'] = this.jerseyNumber;
    return data;
  }
}
