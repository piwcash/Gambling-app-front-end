import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/auth/top_up/top_up_controller.dart';

class TopUpPaymentMethodView extends GetView<TopUpController> {
  const TopUpPaymentMethodView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              yHeight(10.h),
              const CommonHeader(title: 'Payment Method'),
              yHeight(24.h),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppText(
                        text: 'Secure Payment',
                        textSize: 22.spMin,
                        fontWeight: FontWeight.w700,
                        color: AppColors.whiteFCFDFD,
                        fontFamily: AppStrings.fontFamilyManrope,
                      ),
                      yHeight(8.h),
                      AppText(
                        text: 'Complete your top up using Stripe checkout.',
                        textSize: 14.spMin,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey929292,
                        fontFamily: AppStrings.fontFamilyManrope,
                        textAlign: TextAlign.center,
                      ),
                      yHeight(22.h),
                      CommonButton(
                        title: controller.payButtonTitle,
                        onPressed: controller.purchaseTokens,
                      ),
                    ],
                  ),
                ),
              ),
              yHeight(33.h),
            ],
          ),
        ),
      ),
    );
  }
}
