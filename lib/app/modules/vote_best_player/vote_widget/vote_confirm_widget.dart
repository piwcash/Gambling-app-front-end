import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_checkbox.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/vote_best_player/vote_screen/vote_best_player_controller.dart';

class VoteConfirmWidget extends GetView<VoteBestPlayerController> {
  const VoteConfirmWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              const Spacer(flex: 12),
              AppAssets.iconsThumbVote.svg(
                width: 120.w,
                height: 120.w,
                fit: BoxFit.contain,
              ),
              const Spacer(flex: 7),
              AppText(
                text: 'Confirm Your Vote',
                color: AppColors.whiteFCFDFD,
                textSize: 24.spMin,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              yHeight(2.h),
              AppText(
                text: 'You are about to vote for',
                color: AppColors.grey929292,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              yHeight(12.h),
              AppText(
                text: controller.confirmPlayerName,
                color: AppColors.redFF2C32,
                textSize: 40.spMin,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
                fontFamily: AppStrings.fontFamilyManrope,
                maxlines: 1,
              ),
              yHeight(9.h),
              AppText(
                text: 'as ${controller.selectedVoteLabel}',
                color: AppColors.grey929292,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              const Spacer(flex: 20),
              Obx(
                () => _PublicNameToggle(
                  value: controller.showNamePublicly.value,
                  onChanged: controller.onShowNamePubliclyChanged,
                ),
              ),
              yHeight(20.h),
              CommonButton(
                title: 'Confirm Vote',
                onPressed: controller.onConfirmVoteTap,
              ),
              yHeight(11.h),
              CommonButton(
                title: 'Cancel',
                backgroundColor: AppColors.black0D1114,
                onPressed: controller.onCancelVoteTap,
              ),
              yHeight(35.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _PublicNameToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _PublicNameToggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CommonCheckbox(
          value: value,
          onChanged: onChanged,
          size: 15,
          checkSize: 10,
          borderRadius: 4,
        ),
        xWidth(6.w),
        AppText(
          text: 'Show my name publicly in statistics',
          color: AppColors.white,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
          maxlines: 1,
        ),
      ],
    );
  }
}
