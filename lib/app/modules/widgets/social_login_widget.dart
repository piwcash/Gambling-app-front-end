import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:flutter/material.dart';

class SocialLoginWidget extends StatelessWidget {
  const SocialLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppAssets.iconsFb.svg(),
        20.horizontalSpace,
        AppAssets.iconsGoogle.svg(),
        20.horizontalSpace,

        AppAssets.iconsApple.svg(),
      ],
    );
  }
}
