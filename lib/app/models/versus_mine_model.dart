class VersusMineModel {
  int? status;
  String? message;
  List<Data>? data;

  VersusMineModel({this.status, this.message, this.data});

  VersusMineModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
  int? challengerId;
  int? opponentId;
  dynamic fixtureId;
  dynamic challengerTeamId;
  int? betAmount;
  String? status;
  dynamic winnerUserId;
  String? createdAt;
  String? updatedAt;
  Challenger? challenger;
  Opponent? opponent;
  dynamic fixture;
  dynamic challengerTeam;
  dynamic opponentTeam;
  dynamic winner;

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
        ? new Challenger.fromJson(json['challenger'])
        : null;
    opponent = json['opponent'] != null
        ? new Opponent.fromJson(json['opponent'])
        : null;
    fixture = json['fixture'];
    challengerTeam = json['challenger_team'];
    opponentTeam = json['opponent_team'];
    winner = json['winner'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
    data['fixture'] = this.fixture;
    data['challenger_team'] = this.challengerTeam;
    data['opponent_team'] = this.opponentTeam;
    data['winner'] = this.winner;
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
  String? deviceType;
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
  dynamic deviceType;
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
