import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/sign_up_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import 'package:sportbetting/firebase_options.dart';

enum SocialLoginProvider { facebook, google, apple, x }

class AuthLoginController extends GetxController {
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  final rememberMe = true.obs;
  final obscurePassword = true.obs;
  final socialLoginInProgress = false.obs;
  final ApiHelper _apiHelper = ApiHelper.to;

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  void togglePasswordVisibility() {
    obscurePassword.toggle();
  }

  Future<void> signInWithSocialProvider(SocialLoginProvider provider) async {
    if (socialLoginInProgress.value) {
      return;
    }

    if (provider == SocialLoginProvider.facebook ||
        provider == SocialLoginProvider.x) {
      Get.snackbar(
        'Unavailable',
        '${_providerName(provider)} sign-in is not configured yet.',
        colorText: AppColors.white,
      );
      return;
    }

    UserCredential? credential;
    socialLoginInProgress.value = true;
    CustomLoaders.showLoading();
    try {
      await _ensureFirebaseInitialized();
      credential = switch (provider) {
        SocialLoginProvider.google => await _signInWithGoogle(),
        SocialLoginProvider.apple => await _signInWithApple(),
        SocialLoginProvider.facebook || SocialLoginProvider.x => null,
      };
    } on FirebaseAuthException catch (error) {
      if (!_isCancellation(error.code)) {
        _showSocialLoginError(error.message);
      }
    } catch (error) {
      _showSocialLoginError(error.toString());
    } finally {
      CustomLoaders.closeDialog();
      socialLoginInProgress.value = false;
    }
    if (credential?.user != null) {
      Get.offAllNamed(Routes.DASHBOARD);
    }
  }

  Future<void> _ensureFirebaseInitialized() async {
    try {
      Firebase.app();
    } on FirebaseException {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
  }

  Future<UserCredential?> _signInWithGoogle() async {
    final account = await GoogleSignIn().signIn();
    if (account == null) {
      return null;
    }
    final authentication = await account.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: authentication.accessToken,
      idToken: authentication.idToken,
    );
    return FirebaseAuth.instance.signInWithCredential(credential);
  }

  Future<UserCredential> _signInWithApple() {
    final provider = AppleAuthProvider()
      ..addScope('email')
      ..addScope('name');
    return FirebaseAuth.instance.signInWithProvider(provider);
  }

  bool _isCancellation(String code) {
    return code == 'canceled' ||
        code == 'cancelled' ||
        code == 'web-context-cancelled';
  }

  String _providerName(SocialLoginProvider provider) {
    return switch (provider) {
      SocialLoginProvider.facebook => 'Facebook',
      SocialLoginProvider.google => 'Google',
      SocialLoginProvider.apple => 'Apple',
      SocialLoginProvider.x => 'X',
    };
  }

  void _showSocialLoginError(String? message) {
    Get.snackbar(
      'Sign in failed',
      message ?? 'Unable to sign in. Please try again.',
      colorText: AppColors.white,
    );
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // Login Call
  Future<void> signupUser() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.signupUrl, {
        "phone_number": phoneController.text.trim(),
        "password": passwordController.text.trim(),
        "is_term_condition_accepted": "",
      });
      final data = ApiResponse.getResponse(response);
      final signupModel = SignupModel.fromJson(data);
      Storage.saveValue(Constants.token, signupModel.token ?? '');
      await Storage.saveValue('signup_data', signupModel.toJson());
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.DASHBOARD);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }
}
