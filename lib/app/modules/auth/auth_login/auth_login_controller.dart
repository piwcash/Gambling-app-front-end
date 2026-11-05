import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/sign_up_model.dart';
import 'package:sportbetting/app/models/socail_login_model.dart';
import 'package:sportbetting/app/modules/select_interface/select_interface_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import 'package:sportbetting/firebase_options.dart';

enum SocialLoginProvider { facebook, google, apple, x }

class AuthLoginController extends GetxController {
  String get userType => Get.isRegistered<SelectInterfaceController>()
      ? Get.find<SelectInterfaceController>().selectedInterface.value
      : 'User';

  static const String _rememberLoginKey = 'remember_login';
  static const String _rememberedPhoneKey = 'remembered_phone_number';
  static const String _rememberedPasswordKey = 'remembered_password';

  final formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final countryCode = '+91'.obs;
  final passwordController = TextEditingController();

  final rememberMe = false.obs;
  final obscurePassword = true.obs;
  final socialLoginInProgress = false.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  var _isGoogleSignInInitialized = false;
  SocialLoginModel? socialLoginModel;

  @override
  void onInit() {
    super.onInit();
    _loadRememberedLogin();
  }

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
    if (!rememberMe.value) {
      _clearRememberedLogin();
    }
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
      final user = credential?.user;
      if (user != null) {
        await _socialLoginCall(provider: provider, user: user);
      }
    } on GoogleSignInException catch (error) {
      if (error.code != GoogleSignInExceptionCode.canceled) {
        _showSocialLoginError(error.description);
      }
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
    final googleSignIn = GoogleSignIn.instance;
    if (!_isGoogleSignInInitialized) {
      await googleSignIn.initialize();
      _isGoogleSignInInitialized = true;
    }
    final account = await googleSignIn.authenticate();
    final authentication = account.authentication;
    final credential = GoogleAuthProvider.credential(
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

  Future<void> _socialLoginCall({
    required SocialLoginProvider provider,
    required User user,
  }) async {
    final response = await _apiHelper.postApi(Constants.socialLoginUrl, {
      "social_id": user.uid,
      "social_type": _providerName(provider).toLowerCase(),
      "email": user.email,
      "full_name": user.displayName,
      "device_type": Platform.isAndroid ? "android" : "ios",
      "device_token": Storage.getValue(Constants.fcmToken),
    });
    final data = ApiResponse.getResponse(response);
    final signupModel = SignupModel.fromJson(_normalizedSocialLoginData(data));
    await Storage.saveValue(Constants.token, signupModel.token ?? '');
    await Storage.saveValue('signup_data', signupModel.toJson());
    final step = signupModel.data?.step?.toString();
    if (step == '1') {
      Get.offAllNamed(Routes.CREATE_PROFILE);
      return;
    } else if (step == '2') {
      Get.offAllNamed(Routes.TOP_UP);
    } else {
      Get.offAllNamed(Routes.DASHBOARD);
    }
  }

  Map<String, dynamic> _normalizedSocialLoginData(dynamic data) {
    if (data is! Map) return <String, dynamic>{};

    final normalizedData = Map<String, dynamic>.from(data);
    final userData = normalizedData['data'];
    if (userData is Map) {
      final normalizedUserData = Map<String, dynamic>.from(userData);
      normalizedUserData['phone_number'] = userData['phone_number']?.toString();
      normalizedUserData['step'] = userData['step']?.toString();
      normalizedUserData['created_at'] = userData['created_at']?.toString();
      normalizedUserData['updated_at'] = userData['updated_at']?.toString();
      normalizedData['data'] = normalizedUserData;
    }

    normalizedData['message'] = data['message']?.toString();
    normalizedData['token'] = data['token']?.toString();
    return normalizedData;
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

  Future<void> submitLogin() async {
    if (!_validateLoginFields()) {
      return;
    }
    await loginCall();
  }

  bool _validateLoginFields() {
    final phoneNumber = phoneController.text.trim();
    final password = passwordController.text.trim();

    final phoneError = _validatePhoneNumber(phoneNumber);
    if (phoneError != null) {
      _showLoginError(phoneError);
      return false;
    }

    final passwordError = _validatePassword(password);
    if (passwordError != null) {
      _showLoginError(passwordError);
      return false;
    }

    return true;
  }

  String? _validatePhoneNumber(String value) {
    if (value.isEmpty) {
      return 'Phone number ${AppStrings.cantBeEmpty}';
    } else if (value.length != 10 || !GetUtils.isNumericOnly(value)) {
      return AppStrings.enterValidNumber;
    }

    return null;
  }

  String? _validatePassword(String value) {
    if (value.isEmpty) {
      return AppStrings.passwordCantBeEmpty;
    } else if (value.length < 8) {
      return AppStrings.passwordValidation;
    }

    return null;
  }

  void _showLoginError(String message) {
    Get.snackbar('Error', message, colorText: AppColors.white);
  }

  // Login Call
  Future<void> loginCall() async {
    var didNavigate = false;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.loginUrl, {
        "phone_number": "${countryCode.value} ${phoneController.text.trim()}",
        "password": passwordController.text.trim(),
        "device_type": Platform.isAndroid ? "android" : "ios",
        "device_token": Storage.getValue(Constants.fcmToken),
        "role": userType.toLowerCase(),
      });
      final data = ApiResponse.getResponse(response);
      // Save user model
      final signupModel = SignupModel.fromJson(data);
      await Storage.saveValue(Constants.token, signupModel.token ?? '');
      await Storage.saveValue('signup_data', signupModel.toJson());
      await _saveRememberedLogin();
      TextInput.finishAutofillContext(shouldSave: rememberMe.value);
      CustomLoaders.closeDialog();
      didNavigate = true;
      final fullName = signupModel.data?.fullName?.toString().trim();
      Get.offAllNamed(
        fullName == null || fullName.isEmpty
            ? Routes.OTP_VERIFY
            : Routes.DASHBOARD,
      );
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      if (!didNavigate) {
        CustomLoaders.closeDialog();
      }
      if (!isClosed) {
        update();
      }
    }
  }

  void _loadRememberedLogin() {
    rememberMe.value =
        Storage.getValue<bool>(_rememberLoginKey) ?? rememberMe.value;

    if (!rememberMe.value) {
      return;
    }

    phoneController.text =
        Storage.getValue<String>(_rememberedPhoneKey)?.trim() ?? '';
    passwordController.text =
        Storage.getValue<String>(_rememberedPasswordKey) ?? '';
  }

  Future<void> _saveRememberedLogin() async {
    await Storage.saveValue(_rememberLoginKey, rememberMe.value);

    if (!rememberMe.value) {
      await _clearRememberedLogin();
      return;
    }

    await Storage.saveValue(_rememberedPhoneKey, phoneController.text.trim());
    await Storage.saveValue(_rememberedPasswordKey, passwordController.text);
  }

  Future<void> _clearRememberedLogin() async {
    await Storage.removeValue(_rememberedPhoneKey);
    await Storage.removeValue(_rememberedPasswordKey);
    await Storage.saveValue(_rememberLoginKey, false);
  }
}
