import 'package:get/get.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

abstract class Validators {
  static String? validateEmpty(String? v) {
    if (v!.isEmpty) {
      return AppStrings.fieldCantBeEmpty;
    } else {
      return null;
    }
  }

  static String? validateTEmpty<T>(T? v) {
    if (v == null) {
      return AppStrings.fieldCantBeEmpty;
    } else {
      return null;
    }
  }

  static String? validateEmail(String? v) {
    if (v!.isEmpty) {
      return AppStrings.emailCantBeEmpty;
    } else if (!GetUtils.isEmail(v)) {
      return AppStrings.enterValidEmail;
    } else {
      return null;
    }
  }

  static String? validatePhone(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) {
      return AppStrings.fieldCantBeEmpty;
    } else if (value.length != 10 || !GetUtils.isNumericOnly(value)) {
      return AppStrings.enterValidNumber;
    } else {
      return null;
    }
  }

  static String? validateEmailPhone(String? v) {
    if (v!.isEmpty) {
      return AppStrings.fieldCantBeEmpty;
    } else if (GetUtils.isNumericOnly(v)) {
      return validatePhone(v);
    } else {
      return validateEmail(v);
    }
  }

  static String? validatePassword(String? v) {
    if (v!.isEmpty) {
      return AppStrings.passwordCantBeEmpty;
    } else if (v.length < 8) {
      return AppStrings.passwordValidation;
    } else {
      return null;
    }
  }

  static String? validateConfirmPassword(String? v, String password) {
    if (v!.isEmpty || password.isEmpty) {
      return AppStrings.passwordCantBeEmpty;
    } else if (v.length < 8 || password.length < 8 || v != password) {
      return AppStrings.confirmPasswordValidation;
    } else {
      return null;
    }
  }

  static String? validateCheckbox({
    bool v = false,
    String error = AppStrings.checkboxValidation,
  }) {
    if (!v) {
      return error;
    } else {
      return null;
    }
  }
}
