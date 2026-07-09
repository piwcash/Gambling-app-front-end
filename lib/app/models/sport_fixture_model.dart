class SportFixturesModel {
  bool? status;
  String? message;
  Data? data;

  SportFixturesModel({this.status, this.message, this.data});

  SportFixturesModel.fromJson(Map<String, dynamic> json) {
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
  int? currentPage;
  List<Datas>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Data({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      data = <Datas>[];
      json['data'].forEach((v) {
        data!.add(Datas.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(Links.fromJson(v));
      });
    }
    nextPageUrl = json['next_page_url'];
    path = json['path'];
    perPage = json['per_page'];
    prevPageUrl = json['prev_page_url'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = this.currentPage;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['first_page_url'] = this.firstPageUrl;
    data['from'] = this.from;
    data['last_page'] = this.lastPage;
    data['last_page_url'] = this.lastPageUrl;
    if (this.links != null) {
      data['links'] = this.links!.map((v) => v.toJson()).toList();
    }
    data['next_page_url'] = this.nextPageUrl;
    data['path'] = this.path;
    data['per_page'] = this.perPage;
    data['prev_page_url'] = this.prevPageUrl;
    data['to'] = this.to;
    data['total'] = this.total;
    return data;
  }
}

class Datas {
  int? id;
  int? sportmonksId;
  int? leagueId;
  int? homeTeamId;
  int? awayTeamId;
  int? seasonId;
  int? stateId;
  String? startingAt;
  int? homeScore;
  int? awayScore;
  dynamic resultInfo;
  League? league;
  League? homeTeam;
  League? awayTeam;
  Prediction? prediction;

  Datas({
    this.id,
    this.sportmonksId,
    this.leagueId,
    this.homeTeamId,
    this.awayTeamId,
    this.seasonId,
    this.stateId,
    this.startingAt,
    this.homeScore,
    this.awayScore,
    this.resultInfo,
    this.league,
    this.homeTeam,
    this.awayTeam,
    this.prediction,
  });

  Datas.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sportmonksId = json['sportmonks_id'];
    leagueId = json['league_id'];
    homeTeamId = json['home_team_id'];
    awayTeamId = json['away_team_id'];
    seasonId = json['season_id'];
    stateId = json['state_id'];
    startingAt = json['starting_at'];
    homeScore = json['home_score'];
    awayScore = json['away_score'];
    resultInfo = json['result_info'];
    league = json['league'] != null ? League.fromJson(json['league']) : null;
    homeTeam = json['home_team'] != null
        ? League.fromJson(json['home_team'])
        : null;
    awayTeam = json['away_team'] != null
        ? League.fromJson(json['away_team'])
        : null;
    prediction = json['prediction'] != null
        ? Prediction.fromJson(json['prediction'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['sportmonks_id'] = this.sportmonksId;
    data['league_id'] = this.leagueId;
    data['home_team_id'] = this.homeTeamId;
    data['away_team_id'] = this.awayTeamId;
    data['season_id'] = this.seasonId;
    data['state_id'] = this.stateId;
    data['starting_at'] = this.startingAt;
    data['home_score'] = this.homeScore;
    data['away_score'] = this.awayScore;
    data['result_info'] = this.resultInfo;
    if (this.league != null) {
      data['league'] = this.league!.toJson();
    }
    if (this.homeTeam != null) {
      data['home_team'] = this.homeTeam!.toJson();
    }
    if (this.awayTeam != null) {
      data['away_team'] = this.awayTeam!.toJson();
    }
    if (this.prediction != null) {
      data['prediction'] = this.prediction!.toJson();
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

class Prediction {
  int? id;
  int? fixtureId;
  double? homeProbability;
  double? drawProbability;
  double? awayProbability;

  Prediction({
    this.id,
    this.fixtureId,
    this.homeProbability,
    this.drawProbability,
    this.awayProbability,
  });

  Prediction.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fixtureId = json['fixture_id'];
    homeProbability = _toDouble(json['home_probability']);
    drawProbability = _toDouble(json['draw_probability']);
    awayProbability = _toDouble(json['away_probability']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['fixture_id'] = this.fixtureId;
    data['home_probability'] = this.homeProbability;
    data['draw_probability'] = this.drawProbability;
    data['away_probability'] = this.awayProbability;
    return data;
  }

  double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }
}

class Links {
  String? url;
  String? label;
  int? page;
  bool? active;

  Links({this.url, this.label, this.page, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    page = json['page'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = this.url;
    data['label'] = this.label;
    data['page'] = this.page;
    data['active'] = this.active;
    return data;
  }
}
