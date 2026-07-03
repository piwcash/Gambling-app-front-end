import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/models/team_leader_board_model.dart'
    as leader_board;
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';

class TeamLeaderBoardWidget extends StatefulWidget {
  final String? matchId;

  const TeamLeaderBoardWidget({super.key, this.matchId});

  @override
  State<TeamLeaderBoardWidget> createState() => _TeamLeaderBoardWidgetState();
}

class _TeamLeaderBoardWidgetState extends State<TeamLeaderBoardWidget> {
  late final MatchDetailController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<MatchDetailController>()
        ? Get.find<MatchDetailController>()
        : Get.put(MatchDetailController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadTeamLeaderBoard(fixtureId: widget.matchId);
    });
  }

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
              yHeight(10.h),
              const CommonHeader(title: 'Team Leaderboard'),
              yHeight(22.h),
              Expanded(
                child: GetBuilder<MatchDetailController>(
                  builder: (controller) {
                    final leaderBoardPlayers =
                        controller.teamLeaderBoardModel?.data ??
                        <leader_board.Data>[];
                    return RefreshIndicator(
                      color: AppColors.amaranth,
                      backgroundColor: AppColors.black0D1114,
                      onRefresh: () => controller.loadTeamLeaderBoard(
                        fixtureId: widget.matchId,
                      ),
                      child: leaderBoardPlayers.isEmpty
                          ? LayoutBuilder(
                              builder: (context, constraints) {
                                return ListView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  children: [
                                    SizedBox(
                                      height: constraints.maxHeight,
                                      child: const Center(
                                        child: AppText(
                                          text:
                                              'No leaderboard data available.',
                                          color: AppColors.grey929292,
                                          textAlign: TextAlign.center,
                                          lineHeight: 1.3,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            )
                          : ListView.separated(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: EdgeInsets.only(bottom: 26.h),
                              itemCount: leaderBoardPlayers.length,
                              separatorBuilder: (context, index) =>
                                  yHeight(10.h),
                              itemBuilder: (context, index) {
                                return _LeaderBoardTile(
                                  player: leaderBoardPlayers[index],
                                );
                              },
                            ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LearderBoardWidget extends TeamLeaderBoardWidget {
  const LearderBoardWidget({super.key});
}

class _LeaderBoardTile extends StatelessWidget {
  final leader_board.Data player;

  const _LeaderBoardTile({required this.player});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68.h,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          CustomCacheNetworkImage(
            img: player.team?.imagePath ?? "",
            width: 48.w,
            height: 48.w,
            fit: BoxFit.cover,
            shape: ImageShape.circle,
          ),
          xWidth(10.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: player.team?.name?.capitalize ?? 'Unknown player',
                  color: AppColors.whiteFCFDFD,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
                yHeight(3.h),
                AppText(
                  text: "${player.name ?? ""} - ${player.status ?? ''} ",
                  color: AppColors.grey929292,
                  textSize: 12.spMin,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
              ],
            ),
          ),
          xWidth(8.w),
          AppText(
            text: _formattedPoints(player.points),
            color: _pointsColor(player),
            fontWeight: FontWeight.w800,
            fontFamily: AppStrings.fontFamilyManrope,
            maxlines: 1,
          ),
        ],
      ),
    );
  }

  String _formattedPoints(int? points) {
    if (points == null) return '0';
    if (points > 0) {
      return '+$points';
    }

    return points.toString();
  }

  Color _pointsColor(leader_board.Data player) {
    final status = player.status?.toLowerCase() ?? '';
    if (status.contains('loos') || (player.points ?? 0) < 0) {
      return AppColors.redFF2C32;
    }
    return AppColors.green00C951;
  }
}
