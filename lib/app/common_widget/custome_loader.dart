import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/exports.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class CustomLoaders {
  static void showLoading() {
    Get.dialog(
      barrierColor: AppColors.black.withValues(alpha: 0.2),
      barrierDismissible: false,
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
        child: Center(
          child: SizedBox(
            width: 30.w,
            height: 30.h,
            child: CircularProgressIndicator.adaptive(
              backgroundColor: AppColors.green00C951,
            ),
          ),
        ),
      ),
    );
  }

  static void closeDialog() {
    if (Get.isDialogOpen ?? false) {
      Get.close(1);
    }
  }
}
