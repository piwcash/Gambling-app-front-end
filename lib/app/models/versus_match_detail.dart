class VersusMatchDeatilModel {
  int? status;
  String? message;
  Data? data;

  VersusMatchDeatilModel({this.status, this.message, this.data});

  VersusMatchDeatilModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
  int? challengerId;
  int? opponentId;
  int? fixtureId;
  dynamic challengerTeamId;
  int? betAmount;
  String? status;
  dynamic winnerUserId;
  String? createdAt;
  String? updatedAt;
  Challenger? challenger;
  Opponent? opponent;
  Fixture? fixture;
  dynamic challengerTeam;
  dynamic opponentTeam;
  dynamic winner;
  int? totalPot;
  List<int>? availableTeamIds;

  Data({
    this.id,
    this.challengerId,
    this.opponentId,
    this.fixtureId,
    this.challengerTeamId,
    this.betAmount,
    this.status,
    this.winnerUserId,
    this.createdAt,
    this.updatedAt,
    this.challenger,
    this.opponent,
    this.fixture,
    this.challengerTeam,
    this.opponentTeam,
    this.winner,
    this.totalPot,
    this.availableTeamIds,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    challengerId = json['challenger_id'];
    opponentId = json['opponent_id'];
    fixtureId = json['fixture_id'];
    challengerTeamId = json['challenger_team_id'];
    betAmount = json['bet_amount'];
    status = json['status'];
    winnerUserId = json['winner_user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    challenger = json['challenger'] != null
        ? Challenger.fromJson(json['challenger'])
        : null;
    opponent = json['opponent'] != null
        ? Opponent.fromJson(json['opponent'])
        : null;
    fixture = json['fixture'] != null
        ? Fixture.fromJson(json['fixture'])
        : null;
    challengerTeam = json['challenger_team'];
    opponentTeam = json['opponent_team'];
    winner = json['winner'];
    totalPot = json['total_pot'];
    availableTeamIds = json['available_team_ids'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['challenger_id'] = this.challengerId;
    data['opponent_id'] = this.opponentId;
    data['fixture_id'] = this.fixtureId;
    data['challenger_team_id'] = this.challengerTeamId;
    data['bet_amount'] = this.betAmount;
    data['status'] = this.status;
    data['winner_user_id'] = this.winnerUserId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.challenger != null) {
      data['challenger'] = this.challenger!.toJson();
    }
    if (this.opponent != null) {
      data['opponent'] = this.opponent!.toJson();
    }
    if (this.fixture != null) {
      data['fixture'] = this.fixture!.toJson();
    }
    data['challenger_team'] = this.challengerTeam;
    data['opponent_team'] = this.opponentTeam;
    data['winner'] = this.winner;
    data['total_pot'] = this.totalPot;
    data['available_team_ids'] = this.availableTeamIds;
    return data;
  }
}

class Challenger {
  int? id;
  String? fullName;
  String? email;
  dynamic socialId;
  dynamic socialType;
  String? profilePhoto;
  String? country;
  String? phoneNumber;
  String? tokens;
  String? stripeCustomerId;
  int? isNotification;
  dynamic deviceType;
  dynamic deviceToken;
  String? step;
  String? status;
  dynamic emailVerifiedAt;
  int? isTermConditionAccepted;
  String? createdAt;
  String? updatedAt;

  Challenger({
    this.id,
    this.fullName,
    this.email,
    this.socialId,
    this.socialType,
    this.profilePhoto,
    this.country,
    this.phoneNumber,
    this.tokens,
    this.stripeCustomerId,
    this.isNotification,
    this.deviceType,
    this.deviceToken,
    this.step,
    this.status,
    this.emailVerifiedAt,
    this.isTermConditionAccepted,
    this.createdAt,
    this.updatedAt,
  });

  Challenger.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    email = json['email'];
    socialId = json['social_id'];
    socialType = json['social_type'];
    profilePhoto = json['profile_photo'];
    country = json['country'];
    phoneNumber = json['phone_number'];
    tokens = json['tokens'];
    stripeCustomerId = json['stripe_customer_id'];
    isNotification = json['is_notification'];
    deviceType = json['device_type'];
    deviceToken = json['device_token'];
    step = json['step'];
    status = json['status'];
    emailVerifiedAt = json['email_verified_at'];
    isTermConditionAccepted = json['is_term_condition_accepted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['social_id'] = this.socialId;
    data['social_type'] = this.socialType;
    data['profile_photo'] = this.profilePhoto;
    data['country'] = this.country;
    data['phone_number'] = this.phoneNumber;
    data['tokens'] = this.tokens;
    data['stripe_customer_id'] = this.stripeCustomerId;
    data['is_notification'] = this.isNotification;
    data['device_type'] = this.deviceType;
    data['device_token'] = this.deviceToken;
    data['step'] = this.step;
    data['status'] = this.status;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['is_term_condition_accepted'] = this.isTermConditionAccepted;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Opponent {
  int? id;
  String? fullName;
  String? email;
  dynamic socialId;
  dynamic socialType;
  String? profilePhoto;
  String? country;
  String? phoneNumber;
  String? tokens;
  String? stripeCustomerId;
  int? isNotification;
  String? deviceType;
  dynamic deviceToken;
  String? step;
  String? status;
  dynamic emailVerifiedAt;
  int? isTermConditionAccepted;
  String? createdAt;
  String? updatedAt;

  Opponent({
    this.id,
    this.fullName,
    this.email,
    this.socialId,
    this.socialType,
    this.profilePhoto,
    this.country,
    this.phoneNumber,
    this.tokens,
    this.stripeCustomerId,
    this.isNotification,
    this.deviceType,
    this.deviceToken,
    this.step,
    this.status,
    this.emailVerifiedAt,
    this.isTermConditionAccepted,
    this.createdAt,
    this.updatedAt,
  });

  Opponent.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    email = json['email'];
    socialId = json['social_id'];
    socialType = json['social_type'];
    profilePhoto = json['profile_photo'];
    country = json['country'];
    phoneNumber = json['phone_number'];
    tokens = json['tokens'];
    stripeCustomerId = json['stripe_customer_id'];
    isNotification = json['is_notification'];
    deviceType = json['device_type'];
    deviceToken = json['device_token'];
    step = json['step'];
    status = json['status'];
    emailVerifiedAt = json['email_verified_at'];
    isTermConditionAccepted = json['is_term_condition_accepted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['social_id'] = this.socialId;
    data['social_type'] = this.socialType;
    data['profile_photo'] = this.profilePhoto;
    data['country'] = this.country;
    data['phone_number'] = this.phoneNumber;
    data['tokens'] = this.tokens;
    data['stripe_customer_id'] = this.stripeCustomerId;
    data['is_notification'] = this.isNotification;
    data['device_type'] = this.deviceType;
    data['device_token'] = this.deviceToken;
    data['step'] = this.step;
    data['status'] = this.status;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['is_term_condition_accepted'] = this.isTermConditionAccepted;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Fixture {
  int? id;
  int? sportmonksId;
  int? leagueId;
  int? homeTeamId;
  int? awayTeamId;
  int? seasonId;
  int? stateId;
  String? venueName;
  String? venueCityName;
  String? venueAddress;
  dynamic refereeName;
  dynamic attendance;
  String? weatherReport;
  String? startingAt;
  int? homeScore;
  int? awayScore;
  dynamic resultInfo;
  dynamic homeStatistics;
  dynamic awayStatistics;
  String? createdAt;
  String? updatedAt;
  HomeTeam? homeTeam;
  HomeTeam? awayTeam;

  Fixture({
    this.id,
    this.sportmonksId,
    this.leagueId,
    this.homeTeamId,
    this.awayTeamId,
    this.seasonId,
    this.stateId,
    this.venueName,
    this.venueCityName,
    this.venueAddress,
    this.refereeName,
    this.attendance,
    this.weatherReport,
    this.startingAt,
    this.homeScore,
    this.awayScore,
    this.resultInfo,
    this.homeStatistics,
    this.awayStatistics,
    this.createdAt,
    this.updatedAt,
    this.homeTeam,
    this.awayTeam,
  });

  Fixture.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sportmonksId = json['sportmonks_id'];
    leagueId = json['league_id'];
    homeTeamId = json['home_team_id'];
    awayTeamId = json['away_team_id'];
    seasonId = json['season_id'];
    stateId = json['state_id'];
    venueName = json['venue_name'];
    venueCityName = json['venue_city_name'];
    venueAddress = json['venue_address'];
    refereeName = json['referee_name'];
    attendance = json['attendance'];
    weatherReport = json['weather_report'];
    startingAt = json['starting_at'];
    homeScore = json['home_score'];
    awayScore = json['away_score'];
    resultInfo = json['result_info'];
    homeStatistics = json['home_statistics'];
    awayStatistics = json['away_statistics'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    homeTeam = json['home_team'] != null
        ? HomeTeam.fromJson(json['home_team'])
        : null;
    awayTeam = json['away_team'] != null
        ? HomeTeam.fromJson(json['away_team'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['sportmonks_id'] = this.sportmonksId;
    data['league_id'] = this.leagueId;
    data['home_team_id'] = this.homeTeamId;
    data['away_team_id'] = this.awayTeamId;
    data['season_id'] = this.seasonId;
    data['state_id'] = this.stateId;
    data['venue_name'] = this.venueName;
    data['venue_city_name'] = this.venueCityName;
    data['venue_address'] = this.venueAddress;
    data['referee_name'] = this.refereeName;
    data['attendance'] = this.attendance;
    data['weather_report'] = this.weatherReport;
    data['starting_at'] = this.startingAt;
    data['home_score'] = this.homeScore;
    data['away_score'] = this.awayScore;
    data['result_info'] = this.resultInfo;
    data['home_statistics'] = this.homeStatistics;
    data['away_statistics'] = this.awayStatistics;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.homeTeam != null) {
      data['home_team'] = this.homeTeam!.toJson();
    }
    if (this.awayTeam != null) {
      data['away_team'] = this.awayTeam!.toJson();
    }
    return data;
  }
}

class HomeTeam {
  int? id;
  int? sportmonksId;
  String? name;
  String? shortCode;
  String? imagePath;
  String? createdAt;
  String? updatedAt;

  HomeTeam({
    this.id,
    this.sportmonksId,
    this.name,
    this.shortCode,
    this.imagePath,
    this.createdAt,
    this.updatedAt,
  });

  HomeTeam.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sportmonksId = json['sportmonks_id'];
    name = json['name'];
    shortCode = json['short_code'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['sportmonks_id'] = this.sportmonksId;
    data['name'] = this.name;
    data['short_code'] = this.shortCode;
    data['image_path'] = this.imagePath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
