import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/dashboard/dashboard_controller.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/team_leader_board_widget.dart';
import 'package:sportbetting/app/modules/vote_best_player/vote_screen/vote_best_player_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class VoteSuccessfullyWidget extends GetView<VoteBestPlayerController> {
  const VoteSuccessfullyWidget({super.key});

  String? get _voteType {
    final arguments = Get.arguments;
    if (arguments is Map) {
      return arguments['type']?.toString();
    }
    return null;
  }

  void _openLeaderBoard() {
    if (_voteType == LeaderBoardType.team) {
      Get.to(() => const TeamLeaderBoardWidget());
      return;
    }
    Get.toNamed(Routes.LEADERBOARD);
  }

  Future<void> _backToHome() async {
    if (Get.isRegistered<DashboardController>()) {
      await Get.delete<DashboardController>(force: true);
    }
    if (Get.isRegistered<HomeController>()) {
      await Get.delete<HomeController>(force: true);
    }
    Get.offAllNamed(Routes.DASHBOARD);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            child: AppAssets.imagesCelerbrate.png(
              fit: BoxFit.contain,
              width: context.width,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 31.w),
            child: Column(
              children: [
                const Spacer(flex: 25),
                AppAssets.iconsStarTick.svg(width: 75.w, height: 75.w),
                yHeight(20.h),
                AppText(
                  text: 'Vote Submitted\nSuccessfully!',
                  color: AppColors.whiteFCFDFD,
                  textSize: 32.spMin,
                  fontWeight: FontWeight.w700,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.02,
                ),
                yHeight(10.h),
                AppText(
                  text:
                      'Thank you for your vote. Your vote has been\nrecorded.',
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.25,
                ),
                yHeight(26.h),
                CommonButton(
                  title: 'View Leaderboard',
                  onPressed: _openLeaderBoard,
                ),
                yHeight(12.h),
                CommonButton(
                  title: 'Back To Home',
                  backgroundColor: AppColors.black0D1114,
                  onPressed: _backToHome,
                  borderColor: AppColors.grey1C2024,
                ),
                const Spacer(flex: 28),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
