class CategoryModel {
  List<CategoryData>? data; // ✅ Changed from Data to CategoryData
  int? status;
  String? message;

  CategoryModel({this.data, this.status, this.message});

  CategoryModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CategoryData>[]; // ✅ Changed
      json['data'].forEach((v) {
        data!.add(
          CategoryData.fromJson(v),
        ); // ✅ Changed from Data to CategoryData
      });
    }
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['message'] = message;
    return data;
  }

  // ✅ Helper method
  bool get isSuccess => status == 200 || status == 201;
}

class CategoryData {
  // ✅ Renamed from Data to CategoryData
  int? id;
  String? categoryName;
  String? categoryPhoto; // ✅ Changed from Null? to String?
  String? categoryIcon; // ✅ Changed from Null? to String?
  String? createdAt;
  String? updatedAt;

  CategoryData({
    this.id,
    this.categoryName,
    this.categoryPhoto,
    this.categoryIcon,
    this.createdAt,
    this.updatedAt,
  });

  CategoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryName = json['category_name'];
    categoryPhoto = json['category_photo'];
    categoryIcon = json['category_icon'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['category_name'] = categoryName;
    data['category_photo'] = categoryPhoto;
    data['category_icon'] = categoryIcon;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  @override
  String toString() => categoryName ?? '';
}
