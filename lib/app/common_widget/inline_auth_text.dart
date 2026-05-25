import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CommonRichText extends StatelessWidget {
  final String normalText;
  final String actionText;
  final VoidCallback? onTap;

  const CommonRichText({
    super.key,
    required this.normalText,
    required this.actionText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: normalText,
        style: TextStyle(
          color: AppColors.grey676D73,
          fontFamily: AppStrings.fontFamilyManrope,
          fontSize: 16.spMin,
          fontWeight: FontWeight.w500,
        ),
        children: [
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: GestureDetector(
              onTap: onTap,
              child: AppText(
                text: actionText,
                fontFamily: AppStrings.fontFamilyManrope,
                fontWeight: FontWeight.w700,
                color: AppColors.amaranth,
                underline: true,
                underlineColor: AppColors.amaranth,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
