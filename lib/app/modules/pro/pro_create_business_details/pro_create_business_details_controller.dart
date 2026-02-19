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

  void onInit() {
    super.onInit();
    fetchCategories();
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
        "subcategory": subCategoryController.text,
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

  //
  //
  //       final response = await http.get(
  //         Uri.parse('$baseUrl/getCategories'),
  //         headers: {
  //           'Content-Type': 'application/json',
  //           'Accept': 'application/json',
  //         },
  //       );
  //
  //       print('Categories Response: ${response.statusCode}');
  //
  //       if (response.statusCode == 200) {
  //         final categoryModel = CategoryModel.fromJson(
  //             json.decode(response.body));
  //
  //         if (categoryModel.data != null && categoryModel.data!.isNotEmpty) {
  //           categories.value = categoryModel.data!;
  //           print('✅ Loaded ${categories.length} categories');
  //         } else {
  //           Get.snackbar('Info', 'No categories found',
  //               snackPosition: SnackPosition.BOTTOM);
  //         }
  //       } else {
  //         Get.snackbar('Error', 'Failed to load categories',
  //             snackPosition: SnackPosition.BOTTOM);
  //       }
  //     } catch (e) {
  //       Get.snackbar('Error', 'Failed to load categories: $e',
  //           snackPosition: SnackPosition.BOTTOM);
  //       print('❌ Error: $e');
  //     } finally {
  //       isLoadingCategories.value = false;
  //     }
  //   }
  //
  //   void selectCategory(CategoryData? category) {
  //     selectedCategory.value = category;
  //     categoryController.text = category?.categoryName ?? '';
  //
  //     selectedSubCategory.value = null;
  //     subCategoryController.clear();
  //     subCategories.clear();
  //
  //     if (category?.categoryName != null) {
  //       // ✅ Pass category NAME instead of ID
  //       fetchSubCategories(category!.categoryName!);
  //     }
  //   }
  //
  //   // ✅ Changed parameter to String categoryName
  //   Future<void> fetchSubCategories(String categoryName) async {
  //     try {
  //       isLoadingSubCategories.value = true;
  //
  //       final url = '$baseUrl/getSubcategories';
  //
  //       print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
  //       print('🔍 FETCHING SUBCATEGORIES');
  //       print('Category Name: "$categoryName"');
  //       print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
  //
  //       // ✅ Send category NAME as string
  //       final requestBody = json.encode({'category': categoryName});
  //       print('📤 Request: $requestBody');
  //
  //       final response = await http.post(
  //         Uri.parse(url),
  //         headers: {
  //           'Content-Type': 'application/json',
  //           'Accept': 'application/json',
  //         },
  //         body: requestBody,
  //       );
  //
  //       print('📡 Status: ${response.statusCode}');
  //       print('📡 Response: ${response.body}');
  //       print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
  //
  //       if (response.statusCode == 200) {
  //         try {
  //           final subcategoryModel = SubcategoryModel.fromJson(
  //               json.decode(response.body));
  //
  //           if (subcategoryModel.data != null &&
  //               subcategoryModel.data!.isNotEmpty) {
  //             subCategories.value = subcategoryModel.data!;
  //             print('✅ SUCCESS: ${subCategories.length} subcategories loaded');
  //             for (var sub in subCategories) {
  //               print('  - ${sub.subcategoryName}');
  //             }
  //           } else {
  //             print('⚠️ No subcategories found');
  //             Get.snackbar(
  //               'Info',
  //               'No subcategories available for this category',
  //               snackPosition: SnackPosition.BOTTOM,
  //               duration: Duration(seconds: 2),
  //             );
  //             subCategories.clear();
  //           }
  //         } catch (parseError) {
  //           print('❌ Parse error: $parseError');
  //           Get.snackbar('Error', 'Failed to parse response',
  //               snackPosition: SnackPosition.BOTTOM);
  //         }
  //       } else {
  //         final errorData = json.decode(response.body);
  //         print('❌ API Error: ${errorData['message']}');
  //         Get.snackbar(
  //           'Error',
  //           errorData['message'] ?? 'Failed to load subcategories',
  //           snackPosition: SnackPosition.BOTTOM,
  //         );
  //       }
  //     } catch (e, stackTrace) {
  //       print('❌ Exception: $e');
  //       print('Stack: $stackTrace');
  //       Get.snackbar(
  //           'Error', 'Network error', snackPosition: SnackPosition.BOTTOM);
  //     } finally {
  //       isLoadingSubCategories.value = false;
  //       print('🏁 Done - Subcategories: ${subCategories.length}\n');
  //     }
  //   }
  //
  //   void selectSubCategory(SubcategoryData? subCategory) {
  //     selectedSubCategory.value = subCategory;
  //     subCategoryController.text = subCategory?.subcategoryName ?? '';
  //   }
  //
  //   int? get selectedCategoryId => selectedCategory.value?.id;
  //
  //   int? get selectedSubCategoryId => selectedSubCategory.value?.id;
  //
  //   bool validateForm() {
  //     if (businessNameController.text.trim().isEmpty) {
  //       Get.snackbar('Error', 'Please enter business name',
  //           snackPosition: SnackPosition.BOTTOM);
  //       return false;
  //     }
  //     if (roleController.text.trim().isEmpty) {
  //       Get.snackbar('Error', 'Please enter your role',
  //           snackPosition: SnackPosition.BOTTOM);
  //       return false;
  //     }
  //     if (selectedCategory.value == null) {
  //       Get.snackbar('Error', 'Please select a category',
  //           snackPosition: SnackPosition.BOTTOM);
  //       return false;
  //     }
  //     if (selectedSubCategory.value == null) {
  //       Get.snackbar('Error', 'Please select a subcategory',
  //           snackPosition: SnackPosition.BOTTOM);
  //       return false;
  //     }
  //     if (businessDescriptionController.text.trim().isEmpty) {
  //       Get.snackbar('Error', 'Please enter business description',
  //           snackPosition: SnackPosition.BOTTOM);
  //       return false;
  //     }
  //     return true;
  //   }
  //
  //   Future<void> submitBusinessDetails() async {
  //     if (!validateForm()) return;
  //
  //     try {
  //       Get.dialog(Center(child: CircularProgressIndicator()),
  //           barrierDismissible: false);
  //
  //       final response = await http.post(
  //         Uri.parse('$baseUrl/createBusiness'),
  //         headers: {
  //           'Content-Type': 'application/json',
  //           'Accept': 'application/json'
  //         },
  //         body: json.encode({
  //           'business_name': businessNameController.text.trim(),
  //           'service_area': serviceAreaController.text.trim(),
  //           'business_description': businessDescriptionController.text.trim(),
  //           'role': roleController.text.trim(),
  //           'category_id': selectedCategoryId,
  //           'subcategory_id': selectedSubCategoryId,
  //         }),
  //       );
  //
  //       Get.back();
  //
  //       print('Submit Response: ${response.statusCode}');
  //       print('Submit Body: ${response.body}');
  //
  //       if (response.statusCode == 200 || response.statusCode == 201) {
  //         Get.snackbar('Success', 'Business details saved successfully',
  //             snackPosition: SnackPosition.BOTTOM,
  //             backgroundColor: Colors.green,
  //             colorText: Colors.white);
  //       } else {
  //         Get.snackbar('Error', 'Failed to save business details',
  //             snackPosition: SnackPosition.BOTTOM,
  //             backgroundColor: Colors.red,
  //             colorText: Colors.white);
  //       }
  //     } catch (e) {
  //       if (Get.isDialogOpen ?? false) Get.back();
  //       Get.snackbar('Error', 'An error occurred: $e',
  //           snackPosition: SnackPosition.BOTTOM,
  //           backgroundColor: Colors.red,
  //           colorText: Colors.white);
  //     }
  //   }
  //
  //   @overrideg
  //   void onClose() {
  //     businessNameController.dispose();
  //     serviceAreaController.dispose();
  //     businessDescriptionController.dispose();
  //     roleController.dispose();
  //     categoryController.dispose();
  //     subCategoryController.dispose();
  //     super.onClose();
  //   }
  // }
  //
  //
}