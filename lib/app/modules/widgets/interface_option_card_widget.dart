import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class InterfaceOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final Color buttonColor;
  final Color buttonTextColor;
  final VoidCallback onTap;

  const InterfaceOptionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.buttonColor,
    required this.buttonTextColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.greyD1D5DC),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: title,
            color: AppColors.blue030712,
            textSize: 20.spMin,
            fontWeight: FontWeight.w500,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
          ),

          5.verticalSpace,
          AppText(
            text: subtitle,
            color: AppColors.blue4A5565,
            textSize: 16.spMin,
            fontWeight: FontWeight.w400,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            lineHeight: 1.2,
          ),
          8.verticalSpace,

          CustomButton(
            onTap: onTap,
            title: buttonText,
            borderRadius: 12,
            backGroundColor: buttonColor,
            textColor: buttonTextColor,
            textSize: 18.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            textFontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
