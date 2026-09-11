class OddWinningPercentageModel {
  int? status;
  String? message;
  Data? data;

  OddWinningPercentageModel({this.status, this.message, this.data});

  OddWinningPercentageModel.fromJson(Map<String, dynamic> json) {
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
  int? totalBets;
  HomeWin? homeWin;
  HomeWin? awayWin;
  Tie? tie;
  int? betCost;

  Data({
    this.fixtureId,
    this.totalBets,
    this.homeWin,
    this.awayWin,
    this.tie,
    this.betCost,
  });

  Data.fromJson(Map<String, dynamic> json) {
    fixtureId = json['fixture_id'];
    totalBets = json['total_bets'];
    homeWin = json['home_win'] != null
        ? HomeWin.fromJson(json['home_win'])
        : null;
    awayWin = json['away_win'] != null
        ? HomeWin.fromJson(json['away_win'])
        : null;
    tie = json['tie'] != null ? Tie.fromJson(json['tie']) : null;
    betCost = json['bet_cost'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fixture_id'] = this.fixtureId;
    data['total_bets'] = this.totalBets;
    if (this.homeWin != null) {
      data['home_win'] = this.homeWin!.toJson();
    }
    if (this.awayWin != null) {
      data['away_win'] = this.awayWin!.toJson();
    }
    if (this.tie != null) {
      data['tie'] = this.tie!.toJson();
    }
    data['bet_cost'] = this.betCost;
    return data;
  }
}

class HomeWin {
  int? teamId;
  int? betCount;
  String? percentage;

  HomeWin({this.teamId, this.betCount, this.percentage});

  HomeWin.fromJson(Map<String, dynamic> json) {
    teamId = json['team_id'];
    betCount = json['bet_count'];
    percentage = json['percentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['team_id'] = this.teamId;
    data['bet_count'] = this.betCount;
    data['percentage'] = this.percentage;
    return data;
  }
}

class Tie {
  int? betCount;
  String? percentage;

  Tie({this.betCount, this.percentage});

  Tie.fromJson(Map<String, dynamic> json) {
    betCount = json['bet_count'];
    percentage = json['percentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bet_count'] = this.betCount;
    data['percentage'] = this.percentage;
    return data;
  }
}
