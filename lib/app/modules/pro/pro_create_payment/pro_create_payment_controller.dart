import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProCreatePaymentController extends GetxController {
  TextEditingController bankNameController = TextEditingController();
  TextEditingController accountHolderController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController routingNumberController = TextEditingController();
  TextEditingController fanacaController = TextEditingController();
  final createPaymentKey = GlobalKey<FormState>();
  final ApiHelper _apiHelper = ApiHelper.to;

  // create payment validation
  bool createPaymentValid() {
    final isFormValid = createPaymentKey.currentState?.validate() ?? false;
    if (!isFormValid) return false;
    return true;
  }

  // Create payment Api
  Future<void> createPaymentCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.addBankUrl, {
        "account_holder_name": accountHolderController.text.trim(),
        "routing_number": routingNumberController.text.trim(),
        "account_number": accountNumberController.text.trim(),
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      // Navigate routes
      Get.toNamed(Routes.PRO_REVIEW_AND_SUBMIT);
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
