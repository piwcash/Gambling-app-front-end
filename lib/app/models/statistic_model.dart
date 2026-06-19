class StatisticModel {
  bool? status;
  String? message;
  Data? data;

  StatisticModel({this.status, this.message, this.data});

  StatisticModel.fromJson(Map<String, dynamic> json) {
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
  HomeTeam? homeTeam;
  HomeTeam? awayTeam;
  List<Statistics>? statistics;

  Data({this.fixtureId, this.homeTeam, this.awayTeam, this.statistics});

  Data.fromJson(Map<String, dynamic> json) {
    fixtureId = json['fixture_id'];
    homeTeam = json['home_team'] != null
        ? HomeTeam.fromJson(json['home_team'])
        : null;
    awayTeam = json['away_team'] != null
        ? HomeTeam.fromJson(json['away_team'])
        : null;
    if (json['statistics'] != null) {
      statistics = <Statistics>[];
      json['statistics'].forEach((v) {
        statistics!.add(Statistics.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fixture_id'] = this.fixtureId;
    if (this.homeTeam != null) {
      data['home_team'] = this.homeTeam!.toJson();
    }
    if (this.awayTeam != null) {
      data['away_team'] = this.awayTeam!.toJson();
    }
    if (this.statistics != null) {
      data['statistics'] = this.statistics!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HomeTeam {
  int? id;
  String? name;
  String? shortCode;
  String? imagePath;

  HomeTeam({this.id, this.name, this.shortCode, this.imagePath});

  HomeTeam.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortCode = json['short_code'];
    imagePath = json['image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['short_code'] = this.shortCode;
    data['image_path'] = this.imagePath;
    return data;
  }
}

class Statistics {
  String? key;
  String? label;
  int? typeId;
  String? homeValue;
  String? awayValue;
  int? homeRawValue;
  int? awayRawValue;
  String? homePercentage;
  String? awayPercentage;

  Statistics({
    this.key,
    this.label,
    this.typeId,
    this.homeValue,
    this.awayValue,
    this.homeRawValue,
    this.awayRawValue,
    this.homePercentage,
    this.awayPercentage,
  });

  Statistics.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    label = json['label'];
    typeId = json['type_id'];
    homeValue = json['home_value'];
    awayValue = json['away_value'];
    homeRawValue = json['home_raw_value'];
    awayRawValue = json['away_raw_value'];
    homePercentage = json['home_percentage'];
    awayPercentage = json['away_percentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['key'] = this.key;
    data['label'] = this.label;
    data['type_id'] = this.typeId;
    data['home_value'] = this.homeValue;
    data['away_value'] = this.awayValue;
    data['home_raw_value'] = this.homeRawValue;
    data['away_raw_value'] = this.awayRawValue;
    data['home_percentage'] = this.homePercentage;
    data['away_percentage'] = this.awayPercentage;
    return data;
  }
}
