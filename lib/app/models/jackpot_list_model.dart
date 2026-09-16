// ignore_for_file: prefer_collection_literals

class JackpotListModel {
  int? status;
  String? message;
  List<Data>? data;

  JackpotListModel({this.status, this.message, this.data});

  JackpotListModel.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? fixtureId;
  String? title;
  String? homeTeamName;
  String? awayTeamName;
  int? entryFee;
  int? prizePool;
  String? description;
  bool? hasEntered;
  String? submissionStatus;

  Data({
    this.fixtureId,
    this.title,
    this.homeTeamName,
    this.awayTeamName,
    this.entryFee,
    this.prizePool,
    this.description,
    this.hasEntered,
    this.submissionStatus,
  });

  Data.fromJson(Map<String, dynamic> json) {
    fixtureId = json['fixture_id'];
    title = json['title'];
    homeTeamName = json['home_team_name'];
    awayTeamName = json['away_team_name'];
    entryFee = json['entry_fee'];
    prizePool = json['prize_pool'];
    description = json['description'];
    hasEntered = json['has_entered'];
    submissionStatus = json['submission_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['fixture_id'] = this.fixtureId;
    data['title'] = this.title;
    data['home_team_name'] = this.homeTeamName;
    data['away_team_name'] = this.awayTeamName;
    data['entry_fee'] = this.entryFee;
    data['prize_pool'] = this.prizePool;
    data['description'] = this.description;
    data['has_entered'] = this.hasEntered;
    data['submission_status'] = this.submissionStatus;
    return data;
  }
}
