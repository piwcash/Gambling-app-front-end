class PlayerLeaderBoardModel {
  int? status;
  String? message;
  List<Data>? data;

  PlayerLeaderBoardModel({this.status, this.message, this.data});

  PlayerLeaderBoardModel.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? userId;
  String? name;
  String? image;
  int? teamId;
  String? teamName;
  int? playerId;
  String? playerName;
  String? voteType;
  String? status;
  int? points;

  Data({
    this.userId,
    this.name,
    this.image,
    this.teamId,
    this.teamName,
    this.playerId,
    this.playerName,
    this.voteType,
    this.status,
    this.points,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    name = json['name'];
    image = json['image'];
    teamId = json['team_id'];
    teamName = json['team_name'];
    playerId = json['player_id'];
    playerName = json['player_name'];
    voteType = json['vote_type'];
    status = json['status'];
    points = json['points'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = this.userId;
    data['name'] = this.name;
    data['image'] = this.image;
    data['team_id'] = this.teamId;
    data['team_name'] = this.teamName;
    data['player_id'] = this.playerId;
    data['player_name'] = this.playerName;
    data['vote_type'] = this.voteType;
    data['status'] = this.status;
    data['points'] = this.points;
    return data;
  }
}
