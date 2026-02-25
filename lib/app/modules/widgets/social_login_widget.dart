import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/common_modules/login/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SocialLoginWidget extends StatelessWidget {
  const SocialLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppAssets.iconsFb.svg(),
        20.horizontalSpace,
        GestureDetector(
          onTap: () => Get.put(LoginController()).signInWithGoogle(),
          child: AppAssets.iconsGoogle.svg(),
        ),
        20.horizontalSpace,
        GestureDetector(
          onTap: () => Get.put(LoginController()).signInWithApple(),
          child: AppAssets.iconsApple.svg(),
        ),
      ],
    );
  }
}
