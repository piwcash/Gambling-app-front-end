import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class SectionTitleWithBadge extends StatelessWidget {
  final Widget icon;
  final String title;
  final String badgeText;
  final Color iconColor;
  final Color badgeColor, badgeTextColor;

  const SectionTitleWithBadge({
    super.key,
    required this.icon,
    required this.title,
    this.badgeText = 'Required',
    this.iconColor = Colors.orange,
    this.badgeColor = Colors.orange,
    this.badgeTextColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        icon,
        4.horizontalSpace,
        AppText(
          text: title,
          textSize: 16.spMin,
          fontWeight: FontWeight.w500,
          color: AppColors.black,
        ),
        4.horizontalSpace,
        Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(6),
          ),
          child: AppText(
            text: badgeText,
            color: badgeTextColor,
            textSize: 12.spMin,
            fontWeight: FontWeight.w500,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            // style: TextStyle(
            //   fontSize: 11,
            //   fontWeight: FontWeight.w500,
            //   color: badgeColor,
            // ),
          ),
        ),
      ],
    );
  }
}
