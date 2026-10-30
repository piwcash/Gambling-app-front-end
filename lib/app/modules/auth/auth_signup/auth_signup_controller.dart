import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/sign_up_model.dart';
import 'package:sportbetting/app/modules/select_interface/select_interface_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class AuthSignupController extends GetxController {
  String get userType => Get.isRegistered<SelectInterfaceController>()
      ? Get.find<SelectInterfaceController>().selectedInterface.value
      : 'User';

  final formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final countryCode = '+91'.obs;
  // Shared calling codes appear once (for example, +1 for USA / Canada).
  static const countryCodes = <String>[
    '+1',
    '+7',
    '+20',
    '+27',
    '+30',
    '+31',
    '+32',
    '+33',
    '+34',
    '+36',
    '+39',
    '+40',
    '+41',
    '+43',
    '+44',
    '+45',
    '+46',
    '+47',
    '+48',
    '+49',
    '+51',
    '+52',
    '+53',
    '+54',
    '+55',
    '+56',
    '+57',
    '+58',
    '+60',
    '+61',
    '+62',
    '+63',
    '+64',
    '+65',
    '+66',
    '+81',
    '+82',
    '+84',
    '+86',
    '+90',
    '+91',
    '+92',
    '+93',
    '+94',
    '+95',
    '+98',
    '+211',
    '+212',
    '+213',
    '+216',
    '+218',
    '+220',
    '+221',
    '+222',
    '+223',
    '+224',
    '+225',
    '+226',
    '+227',
    '+228',
    '+229',
    '+230',
    '+231',
    '+232',
    '+233',
    '+234',
    '+235',
    '+236',
    '+237',
    '+238',
    '+239',
    '+240',
    '+241',
    '+242',
    '+243',
    '+244',
    '+245',
    '+246',
    '+247',
    '+248',
    '+249',
    '+250',
    '+251',
    '+252',
    '+253',
    '+254',
    '+255',
    '+256',
    '+257',
    '+258',
    '+260',
    '+261',
    '+262',
    '+263',
    '+264',
    '+265',
    '+266',
    '+267',
    '+268',
    '+269',
    '+290',
    '+291',
    '+297',
    '+298',
    '+299',
    '+350',
    '+351',
    '+352',
    '+353',
    '+354',
    '+355',
    '+356',
    '+357',
    '+358',
    '+359',
    '+370',
    '+371',
    '+372',
    '+373',
    '+374',
    '+375',
    '+376',
    '+377',
    '+378',
    '+380',
    '+381',
    '+382',
    '+383',
    '+385',
    '+386',
    '+387',
    '+389',
    '+420',
    '+421',
    '+423',
    '+500',
    '+501',
    '+502',
    '+503',
    '+504',
    '+505',
    '+506',
    '+507',
    '+508',
    '+509',
    '+590',
    '+591',
    '+592',
    '+593',
    '+594',
    '+595',
    '+596',
    '+597',
    '+598',
    '+599',
    '+670',
    '+672',
    '+673',
    '+674',
    '+675',
    '+676',
    '+677',
    '+678',
    '+679',
    '+680',
    '+681',
    '+682',
    '+683',
    '+685',
    '+686',
    '+687',
    '+688',
    '+689',
    '+690',
    '+691',
    '+692',
    '+850',
    '+852',
    '+853',
    '+855',
    '+856',
    '+880',
    '+886',
    '+960',
    '+961',
    '+962',
    '+963',
    '+964',
    '+965',
    '+966',
    '+967',
    '+968',
    '+970',
    '+971',
    '+972',
    '+973',
    '+974',
    '+975',
    '+976',
    '+977',
    '+992',
    '+993',
    '+994',
    '+995',
    '+996',
    '+998',
  ];
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final acceptTerms = false.obs;
  final allowTwilioOtp = false.obs;

  final ApiHelper _apiHelper = ApiHelper.to;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void toggleAcceptTerms(bool value) {
    acceptTerms.value = value;
  }

  void clearTextFields() {
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  Future<void> submitSignup() async {
    if (!_validateSignupFields()) {
      return;
    }
    if (!acceptTerms.value) {
      Get.snackbar(
        'Error',
        'Please accept the ${AppStrings.termsConditions} and ${AppStrings.privacyPolicy}.',
        colorText: AppColors.white,
      );
      return;
    }

    if (!allowTwilioOtp.value) {
      Get.snackbar(
        'Error',
        'Please agree to receive SMS/text messages for OTP verification.',
        colorText: AppColors.white,
      );
      return;
    }

    await signupUser();
  }

  bool _validateSignupFields() {
    final phoneNumber = phoneController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();
    final phoneError = _validatePhoneNumber(phoneNumber);
    if (phoneError != null) {
      showSignupError(phoneError);
      return false;
    }

    final passwordError = validateSignupPassword(password);
    if (passwordError != null) {
      showSignupError(passwordError);
      return false;
    }

    if (confirmPassword.isEmpty) {
      showSignupError(
        '${AppStrings.confirmPassword} ${AppStrings.cantBeEmpty}',
      );
      return false;
    }

    if (confirmPassword != password) {
      showSignupError(AppStrings.confirmPasswordValidation);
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

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Signup api
  Future<void> signupUser() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.signupUrl, {
        "phone_number": "${countryCode.value} ${phoneController.text.trim()}",
        "password": passwordController.text.trim(),
        "is_term_condition_accepted": acceptTerms.value == true ? "1" : "0",
        "is_otp_accepted": allowTwilioOtp.value == true ? "1" : "0",
        "device_type": Platform.isAndroid ? "android" : "ios",
        "device_token": Storage.getValue(Constants.fcmToken),
        "role": userType.toLowerCase(),
      });
      final data = ApiResponse.getResponse(response);
      // Save user model
      final signupModel = SignupModel.fromJson(data);
      Storage.saveValue(Constants.token, signupModel.token ?? '');
      await Storage.saveValue('signup_data', signupModel.toJson());
      clearTextFields();
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.OTP_VERIFY);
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
