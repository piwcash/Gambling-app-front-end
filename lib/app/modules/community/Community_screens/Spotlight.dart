import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_text.dart';

class ProSpotlightTabView extends GetView<CommunityController> {
  const ProSpotlightTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppText(
        text: 'Pro Spotlight Coming Soon',
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.grey6A7282,
      ),
    );
  }
}