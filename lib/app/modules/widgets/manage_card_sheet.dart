import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_payment/customer_payment_controller.dart';
import 'package:capturepro/app/modules/widgets/add_card_sheet.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_assets.dart';

class ManageCardSheet extends GetView<CustomerPaymentController> {
  const ManageCardSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentMethods = <_PaymentMethodModel>[
      const _PaymentMethodModel(
        isDefault: true,
        brandText: 'Visa •••• 4242',
        expiryText: 'Expires 12/25',
        accent: Color(0xFFE07B00),
        accentBg: Color(0xFFFFF4C4),
        actionText: 'Default',
      ),
      const _PaymentMethodModel(
        isDefault: false,
        brandText: 'Visa •••• 4242',
        expiryText: 'Expires 12/25',
        accent: Color(0xFF1D5BFF),
        accentBg: Color(0xFFDCE9FF),
        actionText: 'Set Default',
      ),
    ];

    return SafeArea(
      top: false,
      child: GetBuilder<CustomerPaymentController>(
        init: CustomerPaymentController(),
        builder: (controller) => Container(
          padding: EdgeInsets.fromLTRB(20.w, 23.h, 20.w, 24.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppText(
                      text: 'Payment Methods',
                      color: AppColors.blue101828,
                      textSize: 26.spMin,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppStrings.fontFamilySFPro,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: Get.back,
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: EdgeInsets.all(4.w),
                      child: Icon(
                        Icons.close,
                        size: 26,
                        color: AppColors.blue4A5565,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              AppText(
                text: 'Manage your saved payment methods for\n quick checkout',
                color: AppColors.blue4A5565,
                lineHeight: 1.5,
                textSize: 16.spMin,
                fontWeight: FontWeight.w400,
                fontFamily: AppStrings.fontFamilySFPro,
              ),
              SizedBox(height: 22.h),

              /// List should NOT use Expanded if you want content-height sheet.
              /// Use shrinkWrap ListView with NeverScrollableScrollPhysics.
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: paymentMethods.length,
                separatorBuilder: (_, __) => SizedBox(height: 8.h),
                itemBuilder: (context, index) {
                  final item = paymentMethods[index];
                  return _PaymentMethodTile(
                    isDefault: item.isDefault,
                    brandText: item.brandText,
                    expiryText: item.expiryText,
                    accent: item.accent,
                    accentBg: item.accentBg,
                    actionText: item.actionText,
                    onActionTap: () async {
                      await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => const AddCardBottomSheet(),
                      );
                    },
                    onDeleteTap: () {
                      debugPrint('Delete tapped for ${item.brandText}');
                    },
                  );
                },
              ),

              SizedBox(height: 16.h),

              /// Bottom buttons
              Row(
                children: [
                  Expanded(
                    child: _BottomButton(
                      text: 'Cancel',
                      background: Colors.white,
                      borderColor: const Color(0xFFE5E7EB),
                      textColor: AppColors.blue101828,
                      onTap: Get.back,
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: _BottomButton(
                      text: 'Add New Card',
                      background: const Color(0xFFF7C948),
                      borderColor: const Color(0xFFF7C948),
                      textColor: AppColors.blue101828,
                      onTap: () async {
                        await controller.saveCard();
                        // await showModalBottomSheet(
                        //   context: context,
                        //   isScrollControlled: true,
                        //   backgroundColor: Colors.transparent,
                        //   builder: (_) => const AddCardBottomSheet(),
                        // );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentMethodModel {
  final bool isDefault;
  final String brandText;
  final String expiryText;
  final Color accent;
  final Color accentBg;
  final String actionText;

  const _PaymentMethodModel({
    required this.isDefault,
    required this.brandText,
    required this.expiryText,
    required this.accent,
    required this.accentBg,
    required this.actionText,
  });
}

class _PaymentMethodTile extends StatelessWidget {
  final bool isDefault;
  final String brandText;
  final String expiryText;
  final Color accent;
  final Color accentBg;
  final String actionText;
  final VoidCallback onActionTap;
  final VoidCallback? onDeleteTap;

  const _PaymentMethodTile({
    required this.isDefault,
    required this.brandText,
    required this.expiryText,
    required this.accent,
    required this.accentBg,
    required this.actionText,
    required this.onActionTap,
    this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 50.w,
            height: 50.w,
            decoration: BoxDecoration(
              color: accentBg,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: AppAssets.iconsOrangecard.svg(width: 30, height: 30),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Brand text with default badge
                Row(
                  children: [
                    AppText(
                      text: brandText,
                      color: AppColors.blue101828,
                      textSize: 14.spMin,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (isDefault) ...[
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF4C4),
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(
                            color: const Color(0xFFE8C97A),
                            width: 1,
                          ),
                        ),
                        child: AppText(
                          text: 'Default',
                          textSize: 10.spMin,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF8A5A00),
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: 4.h),
                AppText(
                  text: expiryText,
                  color: AppColors.blue4A5565,
                  textSize: 20.spMin,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          // Show "Set Default" button only when NOT default
          if (!isDefault) ...[
            GestureDetector(
              onTap: onActionTap,
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: const Color(0xFFD1D5DB), width: 1),
                ),
                child: AppText(
                  text: actionText,
                  textSize: 12.spMin,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blue4A5565,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                ),
              ),
            ),
            SizedBox(width: 10.w),
          ],
          GestureDetector(
            onTap: onDeleteTap,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEF0),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: const Icon(
                Icons.delete_outline,
                color: Color(0xFFE11D48),
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomButton extends StatelessWidget {
  final String text;
  final Color background;
  final Color borderColor;
  final Color textColor;
  final VoidCallback onTap;

  const _BottomButton({
    required this.text,
    required this.background,
    required this.borderColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 188,
        height: 56,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: background != Colors.white
              ? [
                  BoxShadow(
                    color: background.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: AppText(
          text: text,
          textSize: 16.spMin,
          fontWeight: FontWeight.w700,
          color: textColor,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
        ),
      ),
    );
  }
}
