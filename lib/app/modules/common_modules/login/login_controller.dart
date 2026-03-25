import 'dart:io';
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/common/util/push_notification_service.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/signup_model.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class LoginController extends GetxController {
  TextEditingController emailTextController = TextEditingController();
  TextEditingController pswdTextController = TextEditingController();

  RxBool rememberMe = true.obs;
  RxBool isPswdVisible = true.obs;
  final formKey = GlobalKey<FormState>();

  final ApiHelper _apiHelper = ApiHelper.to;

  void updateRememberMe(bool val) {
    rememberMe.value = val;
  }

  void updatePasswordVisibility() {
    isPswdVisible.value = !isPswdVisible.value;
  }

  // Login validation
  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  // Common login api
  Future<void> loginCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final fcmToken = await PushNotificationService.getFcmToken();
      final response = await _apiHelper.postApi(Constants.loginUrl, {
        "email": emailTextController.text,
        "password": pswdTextController.text,
        "device_type": Platform.isAndroid ? "android" : "ios",
        "device_token": fcmToken,
        "role": (Storage.getValue(Constants.role) == Roles.pro.name)
            ? "provider"
            : "user",
      });
      final data = ApiResponse.getResponse(response);
      // Save user model
      final signupModel = SignupModel.fromJson(data);
      Storage.saveValue(Constants.token, signupModel.token ?? '');
      await Storage.saveValue('signup_data', signupModel.toJson());
      // Close loader BEFORE navigation
      CustomLoaders.closeDialog();

      // Navigate to next screen
      if (Storage.getValue(Constants.role) == Roles.pro.name) {
        Get.toNamed(Routes.PRO_BOTTOM_NAVBAR);
      } else {
        Get.toNamed(Routes.CUSTOMER_BOTTOM_NAVBAR);
      }
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Social Google Login
  Future<void> signInWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn(
      scopes: ['email', 'profile'],
    );
    try {
      final GoogleSignInAccount? user = await googleSignIn.signIn();
      if (user == null) {
        return;
      }
      printLog('Email: ${user.email}');
      printLog('ID: ${user.id}');
      printLog('Display Name: ${user.displayName}');
      socialLoginCall(user.email, user.id, "google");
    } catch (e) {
      printLog('Google Sign-In Error: $e');
    }
  }

  // Social Apple Login
  Future<void> signInWithApple() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      printLog('Authorization Code: ${credential.authorizationCode}');
    } catch (e) {
      printLog('Apple Sign-In Error: $e');
    }
  }

  // Common login api
  Future<void> socialLoginCall(
    String? email,
    String? id,
    String? socialType,
  ) async {
    CustomLoaders.showLoading();
    update();
    try {
      final fcmToken = await PushNotificationService.getFcmToken();
      final response = await _apiHelper.postApi(Constants.socialLoginUrl, {
        "social_id": id,
        "social_type": socialType,
        "device_type": Platform.isAndroid ? "android" : "ios",
        "device_token": fcmToken,
        "role": (Storage.getValue(Constants.role) == Roles.pro.name)
            ? "provider"
            : "user",
        "email": email,
        "email_alerts": "0",
      });
      final data = ApiResponse.getResponse(response);
      final signupModel = SignupModel.fromJson(data);
      Storage.saveValue(Constants.token, signupModel.token ?? '');
      await Storage.saveValue('signup_data', signupModel.toJson());
      CustomLoaders.closeDialog();
      // Navigate to next screen
      if (Storage.getValue(Constants.role) == Roles.pro.name) {
        if (signupModel.data!.step == 2) {
          Get.toNamed(Routes.PRO_BOTTOM_NAVBAR);
        } else {
          Get.toNamed(Routes.PRO_COMPLETE_PROFILE);
        }
      } else {
        Get.toNamed(Routes.CUSTOMER_BOTTOM_NAVBAR);
      }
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
