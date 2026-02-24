import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/catergory_model.dart';
import '../../../models/create_project_model.dart';
import '../../../models/subcategory_model.dart';

class CustomerNewJobController extends GetxController {

  /// ---------------- TEXT CONTROLLERS ----------------
  TextEditingController titleController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController subCategoryController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController latController = TextEditingController();
  TextEditingController longController = TextEditingController();

  final createProjectKey = GlobalKey<FormState>();

  final ApiHelper _apiHelper = ApiHelper.to;

  /// ---------------- STATE ----------------
  RxBool isCreatingProject = false.obs;
  RxBool isLoadingCategories = false.obs;
  RxBool isLoadingSubCategories = false.obs;

  /// ---------------- DROPDOWN DATA ----------------
  RxList<CategoryData> categories = <CategoryData>[].obs;
  RxList<SubcategoryData> subCategories = <SubcategoryData>[].obs;
  Rx<CategoryData?> selectedCategory = Rx<CategoryData?>(null);
  Rx<SubcategoryData?> selectedSubCategory = Rx<SubcategoryData?>(null);

  int? get selectedCategoryId => selectedCategory.value?.id;

  int? get selectedSubCategoryId => selectedSubCategory.value?.id;

  CategoryModel? categoryModel;
  SubcategoryModel? subcategoryModel;
  CreateProjectModel? createProjectModel;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  /// ---------------- FETCH CATEGORIES ----------------
  Future<void> fetchCategories() async {
    try {
      isLoadingCategories.value = true;
      update();

      final response = await _apiHelper.getApi(Constants.getCategoryUrl);

      ApiResponse.getResponse(response);

      categoryModel = CategoryModel.fromJson(response.body);
      categories.value = categoryModel?.data ?? [];
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingCategories.value = false;
      update();
    }
  }

  /// ---------------- SELECT CATEGORY ----------------
  void selectCategory(CategoryData? category) {
    selectedCategory.value = category;
    categoryController.text = category?.categoryName ?? '';

    // Reset subcategory when category changes
    selectedSubCategory.value = null;
    subCategoryController.clear();
    subCategories.clear();

    // ✅ Pass category NAME not ID (same as business details)
    if (category?.categoryName != null) {
      fetchSubCategories(category!.categoryName!);
    }
  }

  /// ---------------- FETCH SUBCATEGORIES ----------------
  Future<void> fetchSubCategories(String? categoryName) async {
    try {
      isLoadingSubCategories.value = true;
      update();

      final response = await _apiHelper.postApi(Constants.subCategoryUrl, {
        'category': categoryName, // ✅ Send category NAME as string
      });

      ApiResponse.getResponse(response);

      subcategoryModel = SubcategoryModel.fromJson(response.body);
      subCategories.value = subcategoryModel?.data ?? [];

      if (subCategories.isEmpty) {
        Get.snackbar("Info", "No subcategories available for this category");
      }
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingSubCategories.value = false;
      update();
    }
  }

  /// ---------------- SELECT SUBCATEGORY ----------------
  void selectSubCategory(SubcategoryData? subCategory) {
    selectedSubCategory.value = subCategory;
    subCategoryController.text = subCategory?.subcategoryName ?? '';
  }

  /// ---------------- VALIDATE BASIC INFO (FOR FIRST SCREEN) ----------------
  bool validateBasicInfo() {
    if (titleController.text.isEmpty) {
      Get.snackbar("Error", "Job title is required");
      return false;
    }
    else if (categoryController.text.isEmpty) {
      Get.snackbar("Error", "Please select category");
      return false;
    }
    else if (selectedSubCategory.value == null) {
      Get.snackbar("Error", "Please select subcategory");
      return false;
    }

    return true;
  }

  /// ---------------- VALIDATION (FOR FINAL SUBMISSION) ----------------
  bool createProjectValid() {
    // First validate basic info
    if (!validateBasicInfo()) return false;

    // Then validate additional fields
    if (descriptionController.text.isEmpty) {
      Get.snackbar("Error", "Description is required");
      return false;
    }
    else if (locationController.text.isEmpty) {
      Get.snackbar("Error", "Location is required");
      return false;
    }

    return true;
  }

  /// ---------------- CREATE PROJECT API ----------------
  Future<void> createProjectCall() async {
    if (!createProjectValid()) return;

    try {
      isCreatingProject.value = true;
      CustomLoaders.showLoading();
      update();

      final response = await _apiHelper.postApi(
        Constants.createProjectUrl,
        {
          "title": titleController.text,
          "category": categoryController.text, // Send category name
          "subcategory": subCategoryController.text, // Send subcategory name
          "description": descriptionController.text,
          "location": locationController.text,
          "lat": latController.text,
          "long": longController.text,
        },
      );

      ApiResponse.getResponse(response);

      createProjectModel = CreateProjectModel.fromJson(response.body);

      CustomLoaders.closeDialog();

      Get.snackbar("Success", "Project created successfully!");

      /// Navigate after success
      Get.toNamed(Routes.CUSTOMER_JOB_DETAIL);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isCreatingProject.value = false;
      CustomLoaders.closeDialog();
      update();
    }
  }

  /// ---------------- CLEANUP ----------------
  @override
  void onClose() {
    titleController.dispose();
    categoryController.dispose();
    subCategoryController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    latController.dispose();
    longController.dispose();
    super.onClose();
  }
}