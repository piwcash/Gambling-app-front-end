import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class HomeHeader extends StatelessWidget {
  final String userName;
  final String subtitle;
  final int totalVotes;
  final VoidCallback? onVoteTap;

  const HomeHeader({
    super.key,
    required this.userName,
    required this.subtitle,
    required this.totalVotes,
    this.onVoteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          AppAssets.imagesUserPhoto,
          width: 50,
          height: 50,
          fit: BoxFit.contain,
        ),
        xWidth(8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: 'Hi, $userName 👋',
                textSize: 20.spMin,
                color: AppColors.whiteFCFDFD,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              AppText(
                text: subtitle,
                color: AppColors.grey929292,
                fontFamily: AppStrings.fontFamilyManrope,
                textSize: 14.spMin,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => Get.toNamed(Routes.VOTE_BALANCE),
          child: AppAssets.iconsVoteCount.svg(height: 45.h),
        ),
      ],
    );
  }
}
