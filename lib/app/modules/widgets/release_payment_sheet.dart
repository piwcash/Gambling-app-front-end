import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_payment/payment_milstone_widget.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReleasePaymentSheet extends StatelessWidget {
  const ReleasePaymentSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and close button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                text: 'Release Milestone Payment?',
                textSize: 24.spMin,
                fontFamily: AppStrings.fontFamilySFPro,
                fontWeight: FontWeight.w600,
                color: AppColors.black0A0A0A,
              ),
              GestureDetector(
                onTap: () => Get.back(),
                child: Icon(
                  Icons.close,
                  size: 28,
                  color: AppColors.black0A0A0A,
                ),
              ),
            ],
          ),

          yHeight(24.spMin),

          // Milestone details container
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.greyF2EDEE.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.greyD1D5DC.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: 'Due upon completion of:',
                  textSize: 16.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.darkGrey515D6C,
                ),
                yHeight(8.spMin),
                AppText(
                  text: 'Demolition and preparation',
                  textSize: 16.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w500,
                  color: AppColors.darkGrey515D6C,
                ),
                yHeight(8.spMin),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Amount: ',
                        style: TextStyle(
                          fontSize: 18.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          color: AppColors.grey000000,
                        ),
                      ),
                      TextSpan(
                        text: '\$1,500',
                        style: TextStyle(
                          fontSize: 18.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          color: AppColors.darkGreen008236,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          yHeight(16.spMin),

          // Warning/Info container
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFFFFF9E6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.yellowFEDE85, width: 1),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.access_time,
                  size: 20,
                  color: AppColors.darkBlue171D20,
                ),
                xWidth(12.spMin),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text:
                            'This will release the payment to John Smith immediately.',
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.5,
                        lineHeight: 1.3,
                        color: AppColors.darkBlue171D20,
                      ),
                      yHeight(8.spMin),
                      AppText(
                        text:
                            'Make sure this milestone has been completed to your satisfaction.',
                        textSize: 14.spMin,
                        lineHeight: 1.5,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          yHeight(24.spMin),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.greyD1D5DC,
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child: AppText(
                        text: 'Cancel',
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black0A0A0A,
                      ),
                    ),
                  ),
                ),
              ),
              xWidth(12.spMin),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    // Handle release payment
                    Get.back();
                  },
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.yellowFDC700,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: AppText(
                        text: 'Release Payment',
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black0A0A0A,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          yHeight(16.spMin),
        ],
      ),
    );
  }
}
