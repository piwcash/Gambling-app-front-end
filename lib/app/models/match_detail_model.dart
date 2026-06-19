class MatchDetailModel {
  bool? status;
  String? message;
  Data? data;

  MatchDetailModel({this.status, this.message, this.data});

  MatchDetailModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  int? sportmonksId;
  int? leagueId;
  int? homeTeamId;
  int? awayTeamId;
  int? seasonId;
  int? stateId;
  String? venueName;
  String? venueCityName;
  String? startingAt;
  int? homeScore;
  int? awayScore;
  dynamic resultInfo;
  dynamic homeStatistics;
  dynamic awayStatistics;
  String? createdAt;
  String? updatedAt;
  int? eventsCount;
  int? lineupsCount;
  int? statisticsCount;
  League? league;
  League? homeTeam;
  League? awayTeam;
  List<dynamic>? lineups;
  List<dynamic>? events;
  int? isFavorite;

  Data({
    this.id,
    this.sportmonksId,
    this.leagueId,
    this.homeTeamId,
    this.awayTeamId,
    this.seasonId,
    this.stateId,
    this.venueName,
    this.venueCityName,
    this.startingAt,
    this.homeScore,
    this.awayScore,
    this.resultInfo,
    this.homeStatistics,
    this.awayStatistics,
    this.createdAt,
    this.updatedAt,
    this.eventsCount,
    this.isFavorite,
    this.lineupsCount,
    this.statisticsCount,
    this.league,
    this.homeTeam,
    this.awayTeam,
    this.lineups,
    this.events,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isFavorite = json['is_favorite'];
    sportmonksId = json['sportmonks_id'];
    leagueId = json['league_id'];
    homeTeamId = json['home_team_id'];
    awayTeamId = json['away_team_id'];
    venueName = json['venue_name'];
    venueCityName = json['venue_city_name'];
    seasonId = json['season_id'];
    stateId = json['state_id'];
    startingAt = json['starting_at'];
    homeScore = json['home_score'];
    awayScore = json['away_score'];
    resultInfo = json['result_info'];
    homeStatistics = json['home_statistics'];
    awayStatistics = json['away_statistics'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    eventsCount = json['events_count'];
    lineupsCount = json['lineups_count'];
    statisticsCount = json['statistics_count'];
    league = json['league'] != null ? League.fromJson(json['league']) : null;
    homeTeam = json['home_team'] != null
        ? League.fromJson(json['home_team'])
        : null;
    awayTeam = json['away_team'] != null
        ? League.fromJson(json['away_team'])
        : null;
    if (json['lineups'] != null) {
      lineups = <Null>[];
      json['lineups'].forEach((v) {});
    }
    if (json['events'] != null) {
      events = <Null>[];
      json['events'].forEach((v) {});
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['is_favorite'] = this.isFavorite;
    data['sportmonks_id'] = this.sportmonksId;
    data['league_id'] = this.leagueId;
    data['home_team_id'] = this.homeTeamId;
    data['venue_name'] = this.venueName;
    data['venue_city_name'] = this.venueCityName;
    data['away_team_id'] = this.awayTeamId;
    data['season_id'] = this.seasonId;
    data['state_id'] = this.stateId;
    data['starting_at'] = this.startingAt;
    data['home_score'] = this.homeScore;
    data['away_score'] = this.awayScore;
    data['result_info'] = this.resultInfo;
    data['home_statistics'] = this.homeStatistics;
    data['away_statistics'] = this.awayStatistics;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['events_count'] = this.eventsCount;
    data['lineups_count'] = this.lineupsCount;
    data['statistics_count'] = this.statisticsCount;
    if (this.league != null) {
      data['league'] = this.league!.toJson();
    }
    if (this.homeTeam != null) {
      data['home_team'] = this.homeTeam!.toJson();
    }
    if (this.awayTeam != null) {
      data['away_team'] = this.awayTeam!.toJson();
    }
    if (this.lineups != null) {
      data['lineups'] = this.lineups!.map((v) => v.toJson()).toList();
    }
    if (this.events != null) {
      data['events'] = this.events!.map((v) => v.toJson()).toList();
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
