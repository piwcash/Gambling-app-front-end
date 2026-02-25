import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_places_flutter/model/prediction.dart';

import '../../../constants/app_colors.dart';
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
  TextEditingController minAmountController = TextEditingController();
  TextEditingController maxAmountController = TextEditingController();

  /// ---------------- DATE CONTROLLERS ----------------
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  Rx<DateTime?> selectedStartDate = Rx<DateTime?>(null);
  Rx<DateTime?> selectedEndDate = Rx<DateTime?>(null);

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

  /// ---------------- AMOUNT RANGE ----------------
  Rx<RangeValues> amountRange = RangeValues(0, 10000).obs;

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

    // Initialize amount text fields with initial values
    minAmountController.text = '\$${amountRange.value.start.round()}';
    maxAmountController.text = '\$${amountRange.value.end.round()}';

    fetchCategories();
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

  /// ---------------- DATE HELPERS ----------------
  String _formatDate(DateTime d) {
    // Simple format: 2026-02-24 (no intl needed)
    final mm = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return '${d.year}-$mm-$dd';
  }

  Future<DateTime?> _showThemedDatePicker({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) {
    final theme = Theme.of(context);

    return showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,

      // Colors + Size are controlled here
      builder: (context, child) {
        // ---- 1) COLORS ----
        final themed = Theme(
          data: theme.copyWith(
            colorScheme: theme.colorScheme.copyWith(
              primary: AppColors.blue101828, // header bg + selected day
              onPrimary: Colors.white, // header text + selected day text
              surface: Colors.white, // dialog background
              onSurface: AppColors.blue101828, // default text color
            ),

            // Material 2 fallback
            dialogBackgroundColor: Colors.white,

            // Optional: more fine-grained tweaks (Material 3 capable)
            datePickerTheme: DatePickerThemeData(
              todayForegroundColor:
              WidgetStatePropertyAll(AppColors.blue101828),
              // todayBackgroundColor: WidgetStatePropertyAll(Colors.transparent),

              // You can also style day cells:
              // dayForegroundColor: WidgetStateProperty.resolveWith((states) {
              //   if (states.contains(WidgetState.selected)) return Colors.white;
              //   return AppColors.blue101828;
              // }),
            ),

            // (Optional) change Cancel/OK button style
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.blue101828,
              ),
            ),
          ),
          child: child!,
        );

        // ---- 2) SIZE ----
        // This constrains the dialog's max size.
        // Note: showDatePicker enforces some internal constraints, so think of
        // this as "limit max size / make it more compact", not arbitrary scaling.
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 380,  // adjust width
              maxHeight: 520, // adjust height
            ),
            child: themed,
          ),
        );
      },
    );
  }

  DateTime _todayOnly() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day); // midnight
  }

  Future<void> pickStartDate(BuildContext context) async {
    final firstAllowed = _todayOnly();

    // initial date must be within [firstDate, lastDate]
    final initial = selectedStartDate.value ?? firstAllowed;
    final safeInitial = initial.isBefore(firstAllowed) ? firstAllowed : initial;

    final picked = await _showThemedDatePicker(
      context: context,
      initialDate: safeInitial,
      firstDate: firstAllowed,      // ✅ disables all dates before today
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    selectedStartDate.value = picked;
    startDateController.text = _formatDate(picked);

    // If end date is before new start date, reset end date
    final end = selectedEndDate.value;
    if (end != null && end.isBefore(picked)) {
      selectedEndDate.value = null;
      endDateController.clear();
    }

    update();
  }

  Future<void> pickEndDate(BuildContext context) async {
    if (selectedStartDate.value == null) {
      Get.snackbar("Error", "Please select start date first");
      return;
    }

    final start = selectedStartDate.value!;
    final initial = selectedEndDate.value ?? start;

    final picked = await _showThemedDatePicker(
      context: context,
      initialDate: initial,
      firstDate: start,
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    selectedEndDate.value = picked;
    endDateController.text = _formatDate(picked);

    update();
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
    final text =
    minAmountController.text.replaceAll('\$', '').replaceAll(',', '').trim();
    final value = double.tryParse(text);
    if (value != null) {
      minAmountController.text = '\$${value.round()}';
    }
  }

  void formatMaxAmount() {
    final text =
    maxAmountController.text.replaceAll('\$', '').replaceAll(',', '').trim();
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
    } else if (selectedStartDate.value == null) {
      Get.snackbar("Error", "Please select start date");
      return false;
    } else if (selectedEndDate.value == null) {
      Get.snackbar("Error", "Please select end date");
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
    } else if (locationController.text.isEmpty) {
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
          "category": categoryController.text,
          "subcategory": subCategoryController.text,
          "description": descriptionController.text,
          "location": locationController.text,
          "lat": latController.text,
          "long": longController.text,
          "min_amount": amountRange.value.start.round(),
          "max_amount": amountRange.value.end.round(),

          // If your backend expects these keys, keep them; otherwise remove/rename.
          "start_date": startDateController.text,
          "end_date": endDateController.text,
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
    minAmountController.dispose();
    maxAmountController.dispose();

    startDateController.dispose();
    endDateController.dispose();

    super.onClose();
  }
}