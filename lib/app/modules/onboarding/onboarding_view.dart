import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/custom_onboarding_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomOnboardingScaffold(
      child: Column(children: [AppAssets.imagesOnboard1.svg()]),
    );
  }
}
