import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/modules/auth/top_up/top_up_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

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
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: controller.cardNumberController,
                        label: 'Card Number',
                        hintText: 'Enter card number',
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        prefixIcon: _FieldIcon(
                          asset: AppAssets.iconsCreditCard,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(16),
                        ],
                      ),
                      yHeight(12.h),
                      CustomTextField(
                        controller: controller.cardholderNameController,
                        label: 'Cardholder Name',
                        hintText: 'Enter cardholder name',
                        textInputAction: TextInputAction.next,
                        prefixIcon: _FieldIcon(asset: AppAssets.iconsFullName),
                      ),
                      yHeight(12.h),
                      CustomTextField(
                        controller: controller.expiryDateController,
                        label: 'Expiry date',
                        hintText: 'MM/YY',
                        keyboardType: TextInputType.datetime,
                        textInputAction: TextInputAction.next,
                        prefixIcon: _FieldIcon(asset: AppAssets.iconsCalendar),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9/]')),
                          LengthLimitingTextInputFormatter(5),
                        ],
                      ),
                      yHeight(12.h),
                      CustomTextField(
                        controller: controller.cvvController,
                        label: 'CVV',
                        hintText: 'Enter CVV',
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        prefixIcon: _FieldIcon(
                          asset: AppAssets.iconsShieldCheck,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                        ],
                      ),
                      yHeight(17.h),
                      const _OrPayWithDivider(),
                      yHeight(17.h),
                      Row(
                        children: [
                          Expanded(
                            child: _WalletButton(
                              asset: AppAssets.iconsAppleTrans,
                              label: 'Pay',
                              logoWidth: 20.w,
                            ),
                          ),
                          xWidth(15.w),
                          Expanded(
                            child: _WalletButton(
                              asset: AppAssets.iconsGoogleTrans,
                              label: 'Pay',
                              logoWidth: 18.w,
                            ),
                          ),
                        ],
                      ),
                      yHeight(18.h),
                      AppAssets.iconsSecureEnp.svg(),
                    ],
                  ),
                ),
              ),
              CommonButton(
                title: 'Pay 2.00',
                onPressed: () => Get.toNamed(Routes.DASHBOARD),
              ),
              yHeight(33.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrPayWithDivider extends StatelessWidget {
  const _OrPayWithDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: AppColors.white.withValues(alpha: 0.08)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 9.w),
          child: AppText(
            text: 'OR PAY WITH',
            textSize: 12.spMin,
            fontWeight: FontWeight.w400,
            color: AppColors.grey929292,
          ),
        ),
        Expanded(
          child: Divider(color: AppColors.white.withValues(alpha: 0.08)),
        ),
      ],
    );
  }
}

class _WalletButton extends StatelessWidget {
  final String asset;
  final String label;
  final double logoWidth;

  const _WalletButton({
    required this.asset,
    required this.label,
    required this.logoWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45.h,
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          asset.svg(width: logoWidth, height: 18.w),
          xWidth(6.w),
          AppText(
            text: label,
            textSize: 20.spMin,
            fontWeight: FontWeight.w600,
            color: AppColors.whiteFCFDFD,
          ),
        ],
      ),
    );
  }
}

class _FieldIcon extends StatelessWidget {
  final String asset;

  const _FieldIcon({required this.asset});

  @override
  Widget build(BuildContext context) {
    return asset.svg(width: 14.w, height: 14.w, color: AppColors.whiteFCFDFD);
  }
}
