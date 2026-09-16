// ignore_for_file: prefer_collection_literals

class JackpotDetailModel {
  int? status;
  String? message;
  Data? data;

  JackpotDetailModel({this.status, this.message, this.data});

  JackpotDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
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
  int? entryFee;
  int? prizePool;
  String? description;
  bool? hasEntered;
  String? submissionStatus;
  Entry? entry;

  Data({
    this.fixtureId,
    this.entryFee,
    this.prizePool,
    this.description,
    this.hasEntered,
    this.submissionStatus,
    this.entry,
  });

  Data.fromJson(Map<String, dynamic> json) {
    fixtureId = json['fixture_id'];
    entryFee = json['entry_fee'];
    prizePool = json['prize_pool'];
    description = json['description'];
    hasEntered = json['has_entered'];
    submissionStatus = json['submission_status'];
    entry = json['entry'] != null ? Entry.fromJson(json['entry']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['fixture_id'] = this.fixtureId;
    data['entry_fee'] = this.entryFee;
    data['prize_pool'] = this.prizePool;
    data['description'] = this.description;
    data['has_entered'] = this.hasEntered;
    data['submission_status'] = this.submissionStatus;
    if (this.entry != null) {
      data['entry'] = this.entry!.toJson();
    }
    return data;
  }
}

class Entry {
  int? predictedHomeScore;
  int? predictedAwayScore;
  String? homeTeamName;
  String? result;
  int? tokensWon;
  List<Scorers>? scorers;

  Entry({
    this.predictedHomeScore,
    this.predictedAwayScore,
    this.homeTeamName,
    this.result,
    this.tokensWon,
    this.scorers,
  });

  Entry.fromJson(Map<String, dynamic> json) {
    predictedHomeScore = json['predicted_home_score'];
    predictedAwayScore = json['predicted_away_score'];
    homeTeamName = json['home_team_name'];
    result = json['result'];
    tokensWon = json['tokens_won'];
    if (json['scorers'] != null) {
      scorers = <Scorers>[];
      json['scorers'].forEach((v) {
        scorers!.add(Scorers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['predicted_home_score'] = this.predictedHomeScore;
    data['predicted_away_score'] = this.predictedAwayScore;
    data['home_team_name'] = this.homeTeamName;
    data['result'] = this.result;
    data['tokens_won'] = this.tokensWon;
    if (this.scorers != null) {
      data['scorers'] = this.scorers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Scorers {
  int? goalNumber;
  int? playerId;
  String? playerName;
  String? minute;

  Scorers({this.goalNumber, this.playerId, this.playerName, this.minute});

  Scorers.fromJson(Map<String, dynamic> json) {
    goalNumber = json['goal_number'];
    playerId = json['player_id'];
    playerName = json['player_name'];
    minute = json['minute'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['goal_number'] = this.goalNumber;
    data['player_id'] = this.playerId;
    data['player_name'] = this.playerName;
    data['minute'] = this.minute;
    return data;
  }
}
