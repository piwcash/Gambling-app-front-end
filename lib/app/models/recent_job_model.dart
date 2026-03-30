class RecentJobModel {
  List<RecentJobData>? data;
  int? status;
  String? message;

  RecentJobModel({this.data, this.status, this.message});

  factory RecentJobModel.fromJson(Map<String, dynamic> json) {
    return RecentJobModel(
      data: json['data'] != null
          ? (json['data'] as List)
                .map((e) => RecentJobData.fromJson(e))
                .toList()
          : [],
      status: json['status'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.map((e) => e.toJson()).toList(),
      'status': status,
      'message': message,
    };
  }
}

class RecentJobData {
  int? id;
  String? jobTitle;
  String? category;
  String? jobImage;
  double? rating;

  RecentJobData({
    this.id,
    this.jobTitle,
    this.category,
    this.jobImage,
    this.rating,
  });

  factory RecentJobData.fromJson(Map<String, dynamic> json) {
    return RecentJobData(
      id: json['id'],
      jobTitle: json['job_title'] ?? json['jobTitle'],
      category: json['category'],
      jobImage: json['job_image'] ?? json['jobImage'],
      rating: json['rating']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'job_title': jobTitle,
      'category': category,
      'job_image': jobImage,
      'rating': rating,
    };
  }
}
