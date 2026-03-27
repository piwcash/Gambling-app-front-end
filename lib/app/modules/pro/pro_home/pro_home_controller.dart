import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/pro_available_job_model.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../pro_create_business_details/pro_create_business_details_controller.dart';

class ProHomeController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  bool isLoadJob = false;
  AvailableJobModel? availableJobModel;
  TextEditingController searchAvailableJob = TextEditingController();
  String? selectedCategory;
  String? selectedBudget;
  String? selectedPostedTime;
  int? selectedCategoryIndex;

  void selectCategory(int index, String? categoryName) {
    selectedCategoryIndex = index;
    selectedCategory = categoryName;
    update();
  }

  List<Data> get filteredAvailableJobs {
    final query = searchAvailableJob.text.trim().toLowerCase();
    final allJobs = availableJobModel?.data ?? <Data>[];
    if (query.isEmpty) return allJobs;

    return allJobs.where((job) {
      final title = (job.title ?? "").toLowerCase();
      return title.contains(query);
    }).toList();
  }

  void onSearchAvailableJobChanged(String? _) {
    update();
  }

  @override
  void onInit() {
    super.onInit();
    getAvailableJobCall();
    Get.put(ProCreateBusinessDetailsController());
  }

  // Filter validation

  bool filterValidation() {
    if (selectedBudget == null &&
        selectedCategory == null &&
        selectedPostedTime == null) {
      Get.snackbar("Filter", "Please select any category");
    }
    return true;
  }

  // Get available job call
  Future<void> getAvailableJobCall() async {
    try {
      isLoadJob = true;
      update();
      final response = await _apiHelper.postApi(Constants.availableJobUrl, {});
      ApiResponse.getResponse(response);
      availableJobModel = AvailableJobModel.fromJson(response.body);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadJob = false;
      update();
    }
  }

  // Budget ranges

  void budgetToggle(String value) {
    selectedBudget = selectedBudget == value ? null : value;
    update();
  }

  // Budget ranges
  void togglePostedTime(String value) {
    selectedPostedTime = selectedPostedTime == value ? null : value;
    update();
  }

  // Filter call
  Future<void> filterCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.availableJobUrl, {
        "date_filter": selectedPostedTime ?? "",
        "min_price": (selectedBudget == null)
            ? ""
            : (selectedBudget == "\$1000")
            ? "0"
            : selectedBudget!.replaceAll("\$", "").split(" - ")[0],
        "max_price": selectedBudget == null
            ? ""
            : (selectedBudget == "\$1000")
            ? selectedBudget!.replaceAll("\$", "").split(" - ")
            : selectedBudget!.replaceAll("\$", "").split(" - ")[1],
        "category": selectedCategory ?? "",
        "pageNo": "",
      });
      ApiResponse.getResponse(response);
      availableJobModel = AvailableJobModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.back();
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  @override
  void onClose() {
    searchAvailableJob.dispose();
    super.onClose();
  }
}
