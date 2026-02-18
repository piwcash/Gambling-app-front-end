class SubcategoryModel {
  List<SubcategoryData>? data;
  int? status;
  String? message;

  SubcategoryModel({this.data, this.status, this.message});

  SubcategoryModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <SubcategoryData>[];
      json['data'].forEach((v) {
        data!.add(SubcategoryData.fromJson(v));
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

  bool get isSuccess => status == 200 || status == 201;
}

class SubcategoryData {
  int? id;
  int? categoryId;
  String? subcategoryName;
  String? subcategoryPhoto;
  String? subcategoryIcon;
  String? createdAt;
  String? updatedAt;

  SubcategoryData({
    this.id,
    this.categoryId,
    this.subcategoryName,
    this.subcategoryPhoto,
    this.subcategoryIcon,
    this.createdAt,
    this.updatedAt,
  });

  SubcategoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryId = json['category_id'];
    subcategoryName = json['subcategory_name'];
    subcategoryPhoto = json['subcategory_photo'];
    subcategoryIcon = json['subcategory_icon'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['category_id'] = categoryId;
    data['subcategory_name'] = subcategoryName;
    data['subcategory_photo'] = subcategoryPhoto;
    data['subcategory_icon'] = subcategoryIcon;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  @override
  String toString() => subcategoryName ?? '';
}
