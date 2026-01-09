import 'package:capturepro/app/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:get/get.dart';

class CustomBackButton extends StatelessWidget {
  final Widget? leading;
  final Function()? onBackTap;
  final Color? backButtonColor;

  const CustomBackButton({
    super.key,
    this.leading,
    this.onBackTap,
    this.backButtonColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          onBackTap ??
          () {
            Get.back();
          },
      child: Padding(
        padding: EdgeInsets.only(left: 8.w),
        child: AppAssets.iconsArrowLeft.svg(),
      ),
    );
  }
}
