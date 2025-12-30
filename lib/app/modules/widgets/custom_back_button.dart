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
    return IconButton(
      onPressed: onBackTap ?? () => Get.back(),
      icon:
          leading ??
          Icon(
            Icons.arrow_back,
            color: backButtonColor ?? Get.theme.primaryIconTheme.color,
          ).paddingOnly(left: 10.w),
    );
  }
}
