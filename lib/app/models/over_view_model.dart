class OverviewModel {
  bool? status;
  String? message;
  Data? data;

  OverviewModel({this.status, this.message, this.data});

  OverviewModel.fromJson(Map<String, dynamic> json) {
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
  Fixture? fixture;
  List<Goals>? goals;
  List<Cards>? cards;
  MatchInfo? matchInfo;

  Data({this.fixture, this.goals, this.cards, this.matchInfo});

  Data.fromJson(Map<String, dynamic> json) {
    fixture = json['fixture'] != null
        ? Fixture.fromJson(json['fixture'])
        : null;
    if (json['goals'] != null) {
      goals = <Goals>[];
      json['goals'].forEach((v) {
        goals!.add(Goals.fromJson(v));
      });
    }
    if (json['cards'] != null) {
      cards = <Cards>[];
      json['cards'].forEach((v) {
        cards!.add(Cards.fromJson(v));
      });
    }
    matchInfo = json['match_info'] != null
        ? MatchInfo.fromJson(json['match_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.fixture != null) {
      data['fixture'] = this.fixture!.toJson();
    }
    if (this.goals != null) {
      data['goals'] = this.goals!.map((v) => v.toJson()).toList();
    }
    if (this.cards != null) {
      data['cards'] = this.cards!.map((v) => v.toJson()).toList();
    }
    if (this.matchInfo != null) {
      data['match_info'] = this.matchInfo!.toJson();
    }
    return data;
  }
}

class Fixture {
  int? id;
  int? sportmonksId;
  League? league;
  League? homeTeam;
  League? awayTeam;
  int? homeScore;
  int? awayScore;
  String? startingAt;
  String? venueName;
  String? venueCityName;
  String? venueAddress;
  String? location;

  Fixture({
    this.id,
    this.sportmonksId,
    this.league,
    this.homeTeam,
    this.awayTeam,
    this.homeScore,
    this.awayScore,
    this.startingAt,
    this.venueName,
    this.venueCityName,
    this.venueAddress,
    this.location,
  });

  Fixture.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sportmonksId = json['sportmonks_id'];
    league = json['league'] != null ? League.fromJson(json['league']) : null;
    homeTeam = json['home_team'] != null
        ? League.fromJson(json['home_team'])
        : null;
    awayTeam = json['away_team'] != null
        ? League.fromJson(json['away_team'])
        : null;
    homeScore = json['home_score'];
    awayScore = json['away_score'];
    startingAt = json['starting_at'];
    venueName = json['venue_name'];
    venueCityName = json['venue_city_name'];
    venueAddress = json['venue_address'];
    location = json['location'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['sportmonks_id'] = this.sportmonksId;
    if (this.league != null) {
      data['league'] = this.league!.toJson();
    }
    if (this.homeTeam != null) {
      data['home_team'] = this.homeTeam!.toJson();
    }
    if (this.awayTeam != null) {
      data['away_team'] = this.awayTeam!.toJson();
    }
    data['home_score'] = this.homeScore;
    data['away_score'] = this.awayScore;
    data['starting_at'] = this.startingAt;
    data['venue_name'] = this.venueName;
    data['venue_city_name'] = this.venueCityName;
    data['venue_address'] = this.venueAddress;
    data['location'] = this.location;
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

class Goals {
  int? id;
  int? minute;
  String? displayMinute;
  int? typeId;
  String? typeName;
  String? score;
  League? team;
  Player? player;
  String? playerName;
  String? teamName;

  Goals({
    this.id,
    this.minute,
    this.displayMinute,
    this.typeId,
    this.typeName,
    this.score,
    this.team,
    this.player,
    this.playerName,
    this.teamName,
  });

  Goals.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    minute = json['minute'];
    displayMinute = json['display_minute'];
    typeId = json['type_id'];
    typeName = json['type_name'];
    score = json['score'];
    team = json['team'] != null ? League.fromJson(json['team']) : null;
    player = json['player'] != null ? Player.fromJson(json['player']) : null;
    playerName = json['player_name'];
    teamName = json['team_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['minute'] = this.minute;
    data['display_minute'] = this.displayMinute;
    data['type_id'] = this.typeId;
    data['type_name'] = this.typeName;
    data['score'] = this.score;
    if (this.team != null) {
      data['team'] = this.team!.toJson();
    }
    if (this.player != null) {
      data['player'] = this.player!.toJson();
    }
    data['player_name'] = this.playerName;
    data['team_name'] = this.teamName;
    return data;
  }
}

class Player {
  int? id;
  String? name;
  String? displayName;
  dynamic imagePath;

  Player({this.id, this.name, this.displayName, this.imagePath});

  Player.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    displayName = json['display_name'];
    imagePath = json['image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['display_name'] = this.displayName;
    data['image_path'] = this.imagePath;
    return data;
  }
}

class Cards {
  int? id;
  int? minute;
  String? displayMinute;
  int? typeId;
  String? typeName;
  dynamic score;
  League? team;
  Player? player;
  String? playerName;
  String? teamName;

  Cards({
    this.id,
    this.minute,
    this.displayMinute,
    this.typeId,
    this.typeName,
    this.score,
    this.team,
    this.player,
    this.playerName,
    this.teamName,
  });

  Cards.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    minute = json['minute'];
    displayMinute = json['display_minute'];
    typeId = json['type_id'];
    typeName = json['type_name'];
    score = json['score'];
    team = json['team'] != null ? League.fromJson(json['team']) : null;
    player = json['player'] != null ? Player.fromJson(json['player']) : null;
    playerName = json['player_name'];
    teamName = json['team_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['minute'] = this.minute;
    data['display_minute'] = this.displayMinute;
    data['type_id'] = this.typeId;
    data['type_name'] = this.typeName;
    data['score'] = this.score;
    if (this.team != null) {
      data['team'] = this.team!.toJson();
    }
    if (this.player != null) {
      data['player'] = this.player!.toJson();
    }
    data['player_name'] = this.playerName;
    data['team_name'] = this.teamName;
    return data;
  }
}

class MatchInfo {
  dynamic referee;
  dynamic attendance;
  dynamic weather;

  MatchInfo({this.referee, this.attendance, this.weather});

  MatchInfo.fromJson(Map<String, dynamic> json) {
    referee = json['referee'];
    attendance = json['attendance'];
    weather = json['weather'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['referee'] = this.referee;
    data['attendance'] = this.attendance;
    data['weather'] = this.weather;
    return data;
  }
}
