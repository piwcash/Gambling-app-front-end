import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomOnboardingScaffold extends StatelessWidget {
  final Widget child;
  final Alignment? alignment;

  const CustomOnboardingScaffold({
    super.key,
    required this.child,
    this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: alignment ?? Alignment.topCenter,
      children: [
        AppAssets.imagesAuthBg3x.png(),
        Padding(
          padding: EdgeInsets.only(top: context.height * .1),
          child: Column(
            children: [
              AppAssets.logoAppLogo3.png(width: context.width * .3),
              10.verticalSpace,
              child,
            ],
          ),
        ),
      ],
    );
  }
}
