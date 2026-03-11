import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_places_flutter/model/prediction.dart';
import '../../../models/catergory_model.dart';
import '../../../models/create_project_model.dart';
import '../../../models/subcategory_model.dart';

class CustomerNewJobController extends GetxController
    implements CameraOnCompleteListener {
  /// ---------------- TEXT CONTROLLERS ----------------
  TextEditingController titleController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController subCategoryController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController latController = TextEditingController();
  TextEditingController longController = TextEditingController();
  TextEditingController minAmountController = TextEditingController();
  TextEditingController maxAmountController = TextEditingController();
  TextEditingController deadline = TextEditingController();
  RxString uplodaFile = "".obs;

  /// ---------------- DATE CONTROLLERS ----------------
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  Rx<DateTime?> selectedStartDate = Rx<DateTime?>(null);
  Rx<DateTime?> selectedEndDate = Rx<DateTime?>(null);

  final createProjectKey = GlobalKey<FormState>();

  final ApiHelper _apiHelper = ApiHelper.to;
  late CameraHelper cameraHelper;

  /// ---------------- STATE ----------------
  RxBool isCreatingProject = false.obs;
  RxBool isLoadingCategories = false.obs;
  RxBool isLoadingSubCategories = false.obs;

  /// ---------------- STEP MANAGEMENT ----------------
  final currentStep = 0.obs;

  /// ---------------- DROPDOWN DATA ----------------
  RxList<CategoryData> categories = <CategoryData>[].obs;
  RxList<SubcategoryData> subCategories = <SubcategoryData>[].obs;
  Rx<CategoryData?> selectedCategory = Rx<CategoryData?>(null);
  Rx<SubcategoryData?> selectedSubCategory = Rx<SubcategoryData?>(null);

  /// ---------------- AMOUNT RANGE ----------------
  Rx<RangeValues> amountRange = RangeValues(100, 1000).obs;

  // Constants for range limits
  final double minLimit = 0;
  final double maxLimit = 10000;

  int? get selectedCategoryId => selectedCategory.value?.id;
  int? get selectedSubCategoryId => selectedSubCategory.value?.id;

  CategoryModel? categoryModel;
  SubcategoryModel? subcategoryModel;
  CreateProjectModel? createProjectModel;

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
    // Initialize amount text fields with initial values
    minAmountController.text = '\$${amountRange.value.start.round()}';
    maxAmountController.text = '\$${amountRange.value.end.round()}';

    // Reset to first step
    currentStep.value = 0;

    fetchCategories();
  }

  /// ---------------- STEP NAVIGATION ----------------
  void nextStep() {
    if (currentStep.value < 2) {
      currentStep.value++;
      update();
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
      update();
    }
  }

  void goToStep(int step) {
    if (step >= 0 && step <= 2) {
      currentStep.value = step;
      update();
    }
  }

  // Camera file initialize
  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    uplodaFile.value = file;
    update();
  }

  void getPlaceDetailWithLatLng(Prediction prediction) {
    // store lat & long
    latController.text = prediction.lat ?? '';
    longController.text = prediction.lng ?? '';

    // print values
    debugPrint("===== LOCATION SELECTED =====");
    debugPrint("Address: ${prediction.description}");
    debugPrint("Latitude: ${latController.text}");
    debugPrint("Longitude: ${longController.text}");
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
        'category': categoryName,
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

  /// ---------------- UPDATE AMOUNT RANGE FROM SLIDER ----------------
  void updateAmountRange(RangeValues values) {
    amountRange.value = values;

    // Update text fields when slider changes
    minAmountController.text = '\$${values.start.round()}';
    maxAmountController.text = '\$${values.end.round()}';

    update();
  }

  /// ---------------- UPDATE MIN AMOUNT FROM TEXT FIELD ----------------
  void updateMinAmount(String value) {
    // Remove $ and any non-numeric characters
    final cleanValue = value.replaceAll('\$', '').replaceAll(',', '').trim();
    final parsedValue = double.tryParse(cleanValue);

    if (parsedValue != null) {
      // Validate bounds
      if (parsedValue >= minLimit && parsedValue <= amountRange.value.end) {
        amountRange.value = RangeValues(parsedValue, amountRange.value.end);
        update();
      } else if (parsedValue < minLimit) {
        // Reset to minimum
        amountRange.value = RangeValues(minLimit, amountRange.value.end);
        minAmountController.text = '\$${minLimit.round()}';
        update();
      } else if (parsedValue > amountRange.value.end) {
        // Don't allow min to exceed max
        Get.snackbar("Error", "Minimum amount cannot exceed maximum amount");
        minAmountController.text = '\$${amountRange.value.start.round()}';
      }
    }
  }

  /// ---------------- UPDATE MAX AMOUNT FROM TEXT FIELD ----------------
  void updateMaxAmount(String value) {
    // Remove $ and any non-numeric characters
    final cleanValue = value.replaceAll('\$', '').replaceAll(',', '').trim();
    final parsedValue = double.tryParse(cleanValue);

    if (parsedValue != null) {
      // Validate bounds
      if (parsedValue >= amountRange.value.start && parsedValue <= maxLimit) {
        amountRange.value = RangeValues(amountRange.value.start, parsedValue);
        update();
      } else if (parsedValue > maxLimit) {
        // Reset to maximum
        amountRange.value = RangeValues(amountRange.value.start, maxLimit);
        maxAmountController.text = '\$${maxLimit.round()}';
        update();
      } else if (parsedValue < amountRange.value.start) {
        // Don't allow max to be less than min
        Get.snackbar(
          "Error",
          "Maximum amount cannot be less than minimum amount",
        );
        maxAmountController.text = '\$${amountRange.value.end.round()}';
      }
    }
  }

  /// ---------------- FORMAT AMOUNT ON FOCUS LOST ----------------
  void formatMinAmount() {
    final text = minAmountController.text
        .replaceAll('\$', '')
        .replaceAll(',', '')
        .trim();
    final value = double.tryParse(text);
    if (value != null) {
      minAmountController.text = '\$${value.round()}';
    }
  }

  void formatMaxAmount() {
    final text = maxAmountController.text
        .replaceAll('\$', '')
        .replaceAll(',', '')
        .trim();
    final value = double.tryParse(text);
    if (value != null) {
      maxAmountController.text = '\$${value.round()}';
    }
  }

  /// ---------------- VALIDATE BASIC INFO (FOR FIRST SCREEN) ----------------
  bool validateBasicInfo() {
    if (titleController.text.isEmpty) {
      Get.snackbar("Error", "Job title is required");
      return false;
    } else if (categoryController.text.isEmpty) {
      Get.snackbar("Error", "Please select category");
      return false;
    } else if (selectedSubCategory.value == null) {
      Get.snackbar("Error", "Please select subcategory");
      return false;
    } else if (startDateController.text.isEmpty) {
      Get.snackbar("Error", "Please select start date");
      return false;
    } else if (endDateController.text.isEmpty) {
      Get.snackbar("Error", "Please select end date");
      return false;
    }
    return true;
  }

  /// ---------------- VALIDATION (FOR FINAL SUBMISSION) ----------------
  bool createProjectValid() {
    // Validate job detail fields only (not basic info since that's already validated)
    if (descriptionController.text.isEmpty) {
      Get.snackbar("Error", "Description is required");
      return false;
    } else if (locationController.text.isEmpty) {
      Get.snackbar("Error", "Location is required");
      return false;
    } else if (deadline.text.isEmpty) {
      Get.snackbar("Error", "Deadline/Timeline is required");
      return false;
    } else if (uplodaFile.value.isEmpty) {
      Get.snackbar("Error", "Please upload the file.");
      return false;
    }
    return true;
  }

  /// ---------------- CREATE PROJECT API ----------------
  Future<void> createProjectCall() async {
    FormData formData = FormData({
      "files[]": MultipartFile(
        uplodaFile.value,
        filename: uplodaFile.split('/').last,
      ),
      "title": titleController.text,
      "category": categoryController.text,
      "subcategory": subCategoryController.text,
      "description": descriptionController.text,
      "location": locationController.text,
      "lat": latController.text,
      "long": longController.text,
      "min_amount": amountRange.value.start.round(),
      "max_amount": amountRange.value.end.round(),
      "date": formatToAPIDate(startDateController.text),
      "end_date": formatToAPIDate(endDateController.text),
      "deadline_date": formatToAPIDate(deadline.text),
    });
    printLog(formData);
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(
        Constants.createProjectUrl,
        formData,
      );
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.CUSTOMER_POST_SUCCESS);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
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
    minAmountController.dispose();
    maxAmountController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    deadline.dispose();
    super.onClose();
  }
}