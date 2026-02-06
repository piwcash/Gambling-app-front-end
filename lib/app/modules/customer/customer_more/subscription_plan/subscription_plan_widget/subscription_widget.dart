import 'package:flutter/material.dart';
import '../../../../../common/util/exports.dart';
import '../../../../../constants/app_assets.dart';
import '../../../../../constants/app_strings.dart';
import '../../../../widgets/app_text.dart';
import '../../../../widgets/custom_button.dart';

class SubscriptionWidget extends StatelessWidget {
  const SubscriptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Title
              AppText(
                text: AppStrings.ChooseaPlan,
                style: AppTextStyle.title,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),

              // Subtitle with border
              AppText(
                text: AppStrings.SubscriptionText,
                textAlign: TextAlign.center,
                textSize: 16.spMin,
                color: AppColors.grey6A7282,
              ),
              SizedBox(height: 24.h),

              // Standard Plan - Monthly (Golden/Orange)
              _buildPlanCard(
                planName: 'Standard Plan',
                price: '\$299',
                period: '/Month',
                features: [
                  'Unlimited job posts',
                  'Priority matching',
                  'In-app chat & payments',
                ],
                backgroundColor: AppColors.orangeF9A200,
                isHighlighted: true,
              ),
              SizedBox(height: 16.h),

              // Standard Plan - Weekly (White)
              _buildPlanCard(
                planName: 'Standard Plan',
                price: '\$50',
                period: '/Week',
                features: [
                  'Top job visibility',
                  'Instant matching',
                  'Contract finalization',
                  'Payment protection',
                ],
                backgroundColor: AppColors.white,
                isHighlighted: false,
              ),
              SizedBox(height: 14.h),

              // Buy Now Button
              SizedBox(
                width: double.infinity,
                height: 26.h,
                child: CustomButton(
                  title: 'Buy Now',
                  backGroundColor: AppColors.yellowFDC700,
                  borderRadius: 12,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  textFontWeight: FontWeight.w500,
                  onTap: () {
                    // Handle buy now button tap
                  },
                )


              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard({
    required String planName,
    required String price,
    required String period,
    required List<String> features,
    required Color backgroundColor,
    required bool isHighlighted,
  }) {
    final textColor = isHighlighted ? AppColors.white : AppColors.black;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16.r),
        border: isHighlighted
            ? null
            : Border.all(color: AppColors.grey6A7282.withOpacity(0.3), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Plan Name
          AppText(
            text: planName,
            textSize: 20.spMin,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
          SizedBox(height: 8.h),

          // Price
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppText(
                text: price,
                textSize: 38.spMin,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
              AppText(
                text: period,
                textSize: 32.spMin,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Features List
          ...features.map((feature) => Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              children: [
                // Checkmark Icon
                Container(
                  width: 14.w,
                  height: 12.w,
                  decoration: BoxDecoration(
                    color: isHighlighted
                        ? AppColors.white.withOpacity(0.3)
                        : AppColors.green0D542B.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    size: 16.sp,
                    color: isHighlighted ? AppColors.white : AppColors.green0D542B,
                  ),
                ),
                SizedBox(width: 12.w),
                AppText(
                  text: feature,
                  textSize: 16.spMin,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}