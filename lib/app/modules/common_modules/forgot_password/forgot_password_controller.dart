import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  TextEditingController emailTextEditingController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final ApiHelper _apiHelper = ApiHelper.to;

  // forget password validation
  bool forgetPasswordValidation() {
    return formKey.currentState?.validate() ?? false;
  }

  // Forget password api
  Future<void> forgetPasswordCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.forgetPasswordUrl, {
        "email": emailTextEditingController.text,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Storage.saveValue(Constants.email, emailTextEditingController.text);
      // Navigate to next screen
      Get.toNamed(Routes.OTP_VERIFICATION);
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
