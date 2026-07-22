import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/dashboard/dashboard_controller.dart';
import 'package:sportbetting/app/modules/more/payment_method/payment_method_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class PaymentSuccessView extends GetView<PaymentMethodController> {
  const PaymentSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            child: AppAssets.imagesCelerbrate.png(
              fit: BoxFit.contain,
              width: context.width,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 31.w),
            child: Column(
              children: [
                const Spacer(flex: 25),
                AppAssets.iconsStarTick.svg(width: 75.w, height: 75.w),
                yHeight(18.h),
                AppText(
                  text: 'Your Payment Was \nSuccessful!',
                  color: AppColors.whiteFCFDFD,
                  textSize: 29.spMin,
                  fontWeight: FontWeight.w700,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.08,
                ),
                yHeight(8.h),
                AppText(
                  text: '10 votes have been added to your account.',
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.25,
                ),
                yHeight(18.h),
                const _PaymentDetailCard(),
                yHeight(18.h),
                CommonButton(title: 'Go To Home', onPressed: _goToHome),
                const Spacer(flex: 31),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _goToHome() {
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().selectedIndex.value = 0;
      Get.until((route) => route.settings.name == Routes.DASHBOARD);
      return;
    }

    Get.offAllNamed(Routes.DASHBOARD);
  }
}

class _PaymentDetailCard extends StatelessWidget {
  const _PaymentDetailCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.black1C2024.withValues(alpha: 0.62),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.whiteFCFDFD.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: const [
          _PaymentDetailRow(label: 'Amount Paid', value: r'$2.00'),
          _PaymentDetailRow(label: 'Transaction ID', value: 'HGJH534534'),
          _PaymentDetailRow(
            label: 'Date & Time',
            value: 'May 11, 2026 | 10:30 AM',
          ),
        ],
      ),
    );
  }
}

class _PaymentDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _PaymentDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: AppText(
              text: label,
              color: AppColors.grey929292,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
          ),
          Flexible(
            child: AppText(
              text: value,
              color: AppColors.whiteFCFDFD,
              fontWeight: FontWeight.w600,
              fontFamily: AppStrings.fontFamilyManrope,
              textAlign: TextAlign.right,
              maxlines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
