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
import 'package:sportbetting/app/models/card_listing_model.dart'
    as card_listing;
import 'package:sportbetting/app/routes/app_pages.dart';

import 'payment_method_controller.dart';

class PaymentMethodView extends StatefulWidget {
  const PaymentMethodView({super.key});

  @override
  State<PaymentMethodView> createState() => _PaymentMethodViewState();
}

class _PaymentMethodViewState extends State<PaymentMethodView> {
  late final PaymentMethodController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<PaymentMethodController>()
        ? Get.find<PaymentMethodController>()
        : Get.put(PaymentMethodController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getCards();
    });
  }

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
                child: GetBuilder<PaymentMethodController>(
                  init: controller,
                  builder: (controller) {
                    final cards = controller.cardListingModel?.data ?? [];
                    if (cards.isEmpty) {
                      return Center(
                        child: AppText(
                          text: 'No cards added yet',
                          textSize: 16.spMin,
                          color: AppColors.greC9C9C9,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppStrings.fontFamilyManrope,
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: cards.length,
                      separatorBuilder: (context, index) => yHeight(10.h),
                      itemBuilder: (context, index) {
                        final card = cards[index];
                        return _PaymentCardTile(
                          card: card,
                          onDelete: () => controller.deleteCard(card.id),
                        );
                      },
                    );
                  },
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
  final card_listing.Data card;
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
            child: Image.asset(_brandAsset(card.brand), fit: BoxFit.contain),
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
                      text: _lastFourDigits(card.lastFour),
                      textSize: 18.spMin,
                      color: AppColors.whiteFCFDFD,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                  ],
                ),
                AppText(
                  text:
                      'Expires ${_formatExpiry(card.expiryMonth, card.expiryYear)}',
                  textSize: 14.spMin,
                  color: AppColors.greC9C9C9,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
              ],
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onDelete,
            child: Padding(
              padding: EdgeInsets.all(8.w),
              child: AppAssets.iconsTrash.svg(width: 17.w),
            ),
          ),
        ],
      ),
    );
  }

  String _brandAsset(String? brand) {
    final normalizedBrand = brand?.toLowerCase() ?? '';
    if (normalizedBrand.contains('master')) return AppAssets.imagesMarterCard;
    return AppAssets.imagesVisaCard;
  }

  String _formatExpiry(String? month, String? year) {
    final expiryMonth = month ?? '';
    final expiryYear = year ?? '';
    if (expiryMonth.isEmpty && expiryYear.isEmpty) return '';
    final paddedMonth = expiryMonth.padLeft(2, '0');
    final shortYear = expiryYear.length > 2
        ? expiryYear.substring(expiryYear.length - 2)
        : expiryYear;
    return '$paddedMonth/$shortYear';
  }

  String _lastFourDigits(String? value) {
    final digits = value?.replaceAll(RegExp(r'\D'), '') ?? '';
    if (digits.length <= 4) return digits;
    return digits.substring(digits.length - 4);
  }
}
