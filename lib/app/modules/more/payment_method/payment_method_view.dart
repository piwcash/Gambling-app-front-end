import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

import 'payment_method_controller.dart';

class PaymentMethodView extends GetView<PaymentMethodController> {
  const PaymentMethodView({super.key});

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
              yHeight(20.h),
              Expanded(
                child: Obx(
                  () => ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: controller.cards.length,
                    separatorBuilder: (context, index) => yHeight(10.h),
                    itemBuilder: (context, index) {
                      final card = controller.cards[index];
                      return _PaymentCardTile(card: card, onDelete: () {});
                    },
                  ),
                ),
              ),
              CommonButton(
                title: 'Add New Card',
                onPressed: () => Get.toNamed(Routes.ADD_NEW_CARD),
              ),
              yHeight(33.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentCardTile extends StatelessWidget {
  final PaymentCardModel card;
  final VoidCallback onDelete;

  const _PaymentCardTile({required this.card, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 51.h,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 38.w,
            height: 38.w,
            padding: EdgeInsets.all(5.w),
            decoration: BoxDecoration(
              color: AppColors.black1C2024,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Image.asset(card.brandAsset, fit: BoxFit.contain),
          ),
          xWidth(9.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: AppText(
                        text: '••••  ••••  ••••',
                        textSize: 18.spMin,
                        color: AppColors.whiteFCFDFD,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppStrings.fontFamilyManrope,
                        maxlines: 1,
                      ),
                    ),
                    xWidth(8.w),
                    AppText(
                      text: card.lastFourDigits,
                      textSize: 18.spMin,
                      color: AppColors.whiteFCFDFD,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                  ],
                ),
                AppText(
                  text: 'Expires ${card.expiresAt}',
                  textSize: 14.spMin,
                  color: AppColors.greC9C9C9,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
              ],
            ),
          ),
          AppAssets.iconsTrash.svg(width: 17.w),
        ],
      ),
    );
  }
}
