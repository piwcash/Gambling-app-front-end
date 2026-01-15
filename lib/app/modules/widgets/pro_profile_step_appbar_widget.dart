import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';

class ProfileStepAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String heading;

  final String subtitle;
  final int currentStep; // 1-based
  final int totalSteps;
  final VoidCallback? onBack;

  const ProfileStepAppBar({
    super.key,
    required this.title,
    required this.subtitle,
    required this.currentStep,
    required this.totalSteps,
    required this.heading,

    this.onBack,
  });

  @override
  Size get preferredSize => const Size.fromHeight(140);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      top: false,
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            40.verticalSpace,
            // Top AppBar Row
            SizedBox(
              // height: 56,
              child: Row(
                children: [
                  CustomBackButton(),
                  Expanded(
                    child: AppText(
                      text: heading,
                      textAlign: TextAlign.center,
                      textSize: 20.spMin,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blue030712,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: AppText(
                      text: '$currentStep/$totalSteps',
                      textAlign: TextAlign.center,
                      textSize: 20.spMin,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blue030712,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                    ),
                  ),
                ],
              ),
            ),
            10.verticalSpace,
            // Progress Bar
            LinearProgressIndicator(
              value: currentStep / totalSteps,
              minHeight: 6,

              backgroundColor: AppColors.greyF3F4F6,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
            ),

            20.verticalSpace,
            // Title & Subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AppText(
                    text: title,
                    textAlign: TextAlign.center,
                    textSize: 23.spMin,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blue030712,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                  ),
                  5.verticalSpace,
                  AppText(
                    text: subtitle,
                    textAlign: TextAlign.center,
                    textSize: 16.spMin,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey6A7282,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    lineHeight: 1.1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
