import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProCreateBusinessDetailsController extends GetxController {
  TextEditingController businessNameController = TextEditingController();
  TextEditingController serviceAreaController = TextEditingController();
  TextEditingController businessDescriptionController = TextEditingController();
  TextEditingController roleController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController subCategoryController = TextEditingController();
  final createBusinessKey = GlobalKey<FormState>();
  final ApiHelper _apiHelper = ApiHelper.to;

  // Create Profile validation
  bool createProfileValid() {
    final isFormValid = createBusinessKey.currentState?.validate() ?? false;
    if (!isFormValid) return false;
    return true;
  }

  // Complete your profile Api
  Future<void> completeProfileCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.updateProfileUrl, {
        "business_name": "",
        "hourly_rate": "",
        "specialization": "",
        "subcategory": "",
        "location": "",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      // Navigate routes
      Get.toNamed(Routes.PRO_CREATE_BUSINESS_DETAILS);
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
