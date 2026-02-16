import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Add this import

import '../../../../../common/util/exports.dart';
import '../../../../../constants/app_assets.dart';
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
              SizedBox(height: 24.h),

              // Title
              AppText(
                text: AppStrings.ChooseaPlan,
                style: AppTextStyle.title,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 5.h),

              // Subtitle with border
              AppText(
                text: AppStrings.SubscriptionText,
                textAlign: TextAlign.center,
                textSize: 16.spMin,
                fontWeight: FontWeight.w400,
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
                backgroundColor: AppColors.yellowD08700,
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
              SizedBox(height: 20.h),

              // Buy Now Button
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: CustomButton(
                  title: 'Buy Now',
                  backGroundColor: AppColors.yellowFDC700,
                  borderRadius: 12,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  textFontWeight: FontWeight.w500,
                  textSize: 18,
                  onTap: () {},
                ),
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
            : Border.all(
                color: AppColors.grey6A7282.withValues(alpha: 0.3),
                width: 2,
              ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Plan Name
          AppText(
            text: planName,
            textSize: 20.spMin,
            fontFamily: AppStrings.fontFamilyChivo,
            fontWeight: FontWeight.w300,
            color: textColor,
          ),
          SizedBox(height: 3.h),

          // Price
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppText(
                text: price,
                textSize: 38.spMin,
                fontFamily: AppStrings.fontFamilyChivo,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
              AppText(
                text: period,
                textSize: 32.spMin,
                fontFamily: AppStrings.fontFamilyChivo,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ],
          ),
          SizedBox(height: 16.h),

          // Features List
          ...features.map(
            (feature) => Padding(
              padding: EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  // Custom Checkmark Icon from AppAssets
                  Container(
                    width: 18.w,
                    height: 18.w,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.iconsCircleCheck, // Your custom check icon
                        width: 22.w,
                        height: 22.w,
                        colorFilter: ColorFilter.mode(
                          isHighlighted
                              ? AppColors.white
                              : AppColors.green0D542B,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  AppText(
                    text: feature,
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyChivo,
                    fontWeight: FontWeight.w500,
                    color: isHighlighted
                        ? AppColors.white
                        : AppColors.grey5F5F5F,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
