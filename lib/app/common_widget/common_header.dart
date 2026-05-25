import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import '../common/util/exports.dart';

class CommonHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBackTap;
  final Widget? actionWidget;
  final bool showBackButton;

  const CommonHeader({
    super.key,
    required this.title,
    this.onBackTap,
    this.actionWidget,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// BACK BUTTON
          if (showBackButton)
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: onBackTap ?? Get.back,
                child: AppAssets.iconsBackIcon.svg(width: 20.w, height: 15.h),
              ),
            ),

          /// TITLE
          Center(
            child: AppText(
              text: title,
              fontFamily: AppStrings.fontFamilyManrope,
              textSize: 24.spMin,
              fontWeight: FontWeight.w600,
            ),
          ),

          /// RIGHT ACTION
          if (actionWidget != null)
            Align(alignment: Alignment.centerRight, child: actionWidget!),
        ],
      ),
    );
  }
}
