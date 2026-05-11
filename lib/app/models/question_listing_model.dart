class QuestiongListingModel {
  int? status;
  String? message;
  List<Data>? data;

  QuestiongListingModel({this.status, this.message, this.data});

  QuestiongListingModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  int? userId;
  String? question;
  String? category;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? likesCount;
  int? answersCount;
  int? isLike;
  User? user;
  List<Answers>? answers;

  Data({
    this.id,
    this.userId,
    this.question,
    this.category,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.likesCount,
    this.answersCount,
    this.isLike,
    this.user,
    this.answers,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    question = json['question'];
    category = json['category'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    likesCount = json['likes_count'];
    answersCount = json['answers_count'];
    isLike = json['is_like'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    if (json['answers'] != null) {
      answers = <Answers>[];
      json['answers'].forEach((v) {
        answers!.add(Answers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['question'] = this.question;
    data['category'] = this.category;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['likes_count'] = this.likesCount;
    data['answers_count'] = this.answersCount;
    data['is_like'] = this.isLike;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.answers != null) {
      data['answers'] = this.answers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  int? id;
  String? email;
  String? fullName;
  String? photo;
  int? status;

  User({this.id, this.email, this.fullName, this.photo, this.status});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    fullName = json['full_name'];
    photo = json['photo'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['email'] = this.email;
    data['full_name'] = this.fullName;
    data['photo'] = this.photo;
    data['status'] = this.status;
    return data;
  }
}

class Answers {
  int? id;
  int? questionPostId;
  int? userId;
  String? answers;
  int? status;
  String? createdAt;
  String? updatedAt;
  User? user;

  Answers({
    this.id,
    this.questionPostId,
    this.userId,
    this.answers,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  Answers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    questionPostId = json['question_post_id'];
    userId = json['user_id'];
    answers = json['answers'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['question_post_id'] = this.questionPostId;
    data['user_id'] = this.userId;
    data['answers'] = this.answers;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}
