import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/constants/app_assets.dart';

class BackIconButton extends StatelessWidget {
  const BackIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: Get.back,
      child: SizedBox(
        width: 32.w,
        height: 24.h,
        child: Align(
          alignment: Alignment.centerLeft,
          child: AppAssets.iconsBackIcon.svg(width: 20.w, height: 15.h),
        ),
      ),
    );
  }
}
