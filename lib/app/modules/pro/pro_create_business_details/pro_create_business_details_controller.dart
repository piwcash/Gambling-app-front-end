import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/catergory_model.dart';
import '../../../models/subcategory_model.dart';

class ProCreateBusinessDetailsController extends GetxController {
  TextEditingController businessNameController = TextEditingController();
  TextEditingController serviceAreaController = TextEditingController();
  TextEditingController businessDescriptionController = TextEditingController();
  TextEditingController roleController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController subCategoryController = TextEditingController();

  RxList<CategoryData> categories = <CategoryData>[].obs;
  RxList<SubcategoryData> subCategories = <SubcategoryData>[].obs;
  Rx<CategoryData?> selectedCategory = Rx<CategoryData?>(null);
  Rx<SubcategoryData?> selectedSubCategory = Rx<SubcategoryData?>(null);
  final createBusinessKey = GlobalKey<FormState>();
  final ApiHelper _apiHelper = ApiHelper.to;
  int? get selectedCategoryId => selectedCategory.value?.id;
  int? get selectedSubCategoryId => selectedSubCategory.value?.id;
  RxBool isLoadingCategories = false.obs;
  RxBool isLoadingSubCategories = false.obs;
  CategoryModel? categoryModel;
  SubcategoryModel? subcategoryModel;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  RxList<SubcategoryData> selectedSubCategories = <SubcategoryData>[].obs;

  void addSubCategory(SubcategoryData value) {
    if (!selectedSubCategories.contains(value)) {
      selectedSubCategories.add(value);
    }
  }

  void removeSubCategory(SubcategoryData value) {
    selectedSubCategories.remove(value);
  }

  // Create Profile validation
  bool createProfileValid() {
    if (businessNameController.text.isEmpty) {
      Get.snackbar("Error", "Business name is required.");
      return false;
    } else if (roleController.text.isEmpty) {
      Get.snackbar("Error", "Role is required.");
      return false;
    } else if (categoryController.text.isEmpty) {
      Get.snackbar("Error", "Please select category");
      return false;
    } else if (selectedSubCategory.value == null) {
      Get.snackbar("Error", "Please select sub category");
      return false;
    } else if (serviceAreaController.text.isEmpty) {
      Get.snackbar("Error", "Service area is required.");
      return false;
    }
    return true;
  }

  // Get Category Api
  Future<void> fetchCategories() async {
    try {
      isLoadingCategories.value = true;
      update();
      final response = await _apiHelper.getApi(Constants.getCategoryUrl);
      ApiResponse.getResponse(response);
      categoryModel = CategoryModel.fromJson(response.body);
      categories.value = categoryModel?.data ?? [];
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingCategories.value = false;
      update();
    }
  }

  void selectCategory(CategoryData? category) {
    selectedCategory.value = category;
    categoryController.text = category?.categoryName ?? '';
    selectedSubCategory.value = null;
    subCategoryController.clear();
    subCategories.clear();
    if (category?.categoryName != null) {
      fetchSubCategories(category!.categoryName!);
    }
  }

  // Fetch Subcategory Api
  Future<void> fetchSubCategories(String? categoryName) async {
    try {
      isLoadingSubCategories.value = true;
      update();
      final response = await _apiHelper.postApi(Constants.subCategoryUrl, {
        'category': categoryName,
      });
      ApiResponse.getResponse(response);
      isLoadingSubCategories.value = false;
      subcategoryModel = SubcategoryModel.fromJson(response.body);
      subCategories.value = subcategoryModel?.data ?? [];
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingSubCategories.value = false;
      update();
    }
  }

  // Complete your profile Api
  Future<void> createBusinessCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.updateProfileUrl, {
        "business_name": businessNameController.text,
        "hourly_rate": roleController.text,
        "specialization": categoryController.text,
        "subcategory": selectedSubCategories.join(','),
        "location": serviceAreaController.text,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      // Navigate routes
      Get.toNamed(Routes.PRO_LICENSE_AND_INSURANCE);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }
}
