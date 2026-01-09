import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class AuthTitleWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthTitleWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        titleRichText(),
        5.verticalSpace,

        AppText(
          textAlign: TextAlign.center,
          text: subtitle,
          textSize: 16.spMin,
          fontWeight: FontWeight.w400,
          color: AppColors.blue4A5565,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          lineHeight: 1.5,
        ),
      ],
    );
  }
}

//title rich text
Widget titleRichText() {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(
          text: AppStrings.welcomeTo,

          style: TextStyle(
            fontSize: 28.spMin,
            fontWeight: FontWeight.w500,
            color: AppColors.blue030712,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
          ),
        ),

        TextSpan(
          text: AppStrings.capturePro,
          style: TextStyle(
            fontSize: 28.spMin,
            fontWeight: FontWeight.w500,
            color: AppColors.yellowA65F00,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
          ),
        ),
      ],
    ),
  );
}

class AuthTitleWidget2 extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthTitleWidget2({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppText(
          textAlign: TextAlign.center,
          text: title,
          textSize: 28.spMin,
          fontWeight: FontWeight.w500,
          color: AppColors.blue030712,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
        ),
        5.verticalSpace,

        AppText(
          textAlign: TextAlign.center,
          text: subtitle,
          textSize: 16.spMin,
          fontWeight: FontWeight.w400,
          color: AppColors.blue4A5565,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          lineHeight: 1.5,
        ),
      ],
    );
  }
}
