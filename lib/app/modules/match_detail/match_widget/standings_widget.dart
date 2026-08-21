import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_action_button.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/common_widget/standing_shimmer.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';

import '../../vote_best_player/vote_screen/vote_best_player_controller.dart';

class StandingsWidget extends StatelessWidget {
  final List<StandingTeam> teams;
  final int? fixtureID;
  final VoidCallback? onBestPlayerTap;
  final VoidCallback? onWorstPlayerTap;

  const StandingsWidget({
    super.key,
    this.teams = defaultStandingTeams,
    this.onBestPlayerTap,
    this.onWorstPlayerTap,
    this.fixtureID,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: GetBuilder<MatchDetailController>(
        builder: (controller) {
          final standingTeams = _standingTeamsFromController(controller);
          return Column(
            children: [
              if (controller.isStanding) ...{
                StandingShimmer(),
              } else ...{
                if (standingTeams.isEmpty)
                  SizedBox(
                    height: 200.h,
                    child: Center(
                      child: AppText(
                        text: 'No data found',
                        textSize: 14.spMin,
                        color: AppColors.grey929292,
                      ),
                    ),
                  )
                else
                  _StandingsTable(teams: standingTeams),
                yHeight(15.h),
                (standingTeams.isEmpty)
                    ? SizedBox()
                    : actionButtons(fixtureID: fixtureID ?? 0),
              },
            ],
          );
        },
      ),
    );
  }
}

class StandingTeam {
  final int rank;
  final String name;
  final int played;
  final int goalDifference;
  final int points;
  final bool isHighlighted;
  final String imagePath;

  const StandingTeam({
    required this.rank,
    required this.name,
    required this.played,
    required this.goalDifference,
    required this.points,
    this.isHighlighted = false,
    this.imagePath = '',
  });
}

List<StandingTeam> _standingTeamsFromController(
  MatchDetailController controller,
) {
  final standings = controller.standingModel?.data ?? [];
  if (standings.isEmpty) return [];

  final homeTeamId = controller.matchDetailModel?.data?.homeTeamId;
  final awayTeamId = controller.matchDetailModel?.data?.awayTeamId;
  final sortedStandings = [...standings]
    ..sort((a, b) => (a.position ?? 0).compareTo(b.position ?? 0));

  return sortedStandings.asMap().entries.map((entry) {
    final item = entry.value;
    final teamId = item.teamId;
    return StandingTeam(
      rank: entry.key + 1,
      name: item.team?.name ?? 'Team',
      played: item.played ?? 0,
      goalDifference: (item.goalsFor ?? 0) - (item.goalsAgainst ?? 0),
      points: item.points ?? 0,
      imagePath: item.team?.imagePath ?? '',
      isHighlighted: teamId == homeTeamId || teamId == awayTeamId,
    );
  }).toList();
}

class _StandingsTable extends StatelessWidget {
  final List<StandingTeam> teams;

  const _StandingsTable({required this.teams});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _HeaderRow(),
        yHeight(5.h),
        for (final team in teams) _StandingRow(team: team),
      ],
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 17.h,
      child: Row(
        children: [
          TableText(
            text: '#',
            width: 35.w,
            color: AppColors.grey929292,
            textSize: 16.spMin,
          ),
          Expanded(
            child: TableText(
              text: 'Team',
              textSize: 16.spMin,
              color: AppColors.grey929292,
            ),
          ),
          TableText(
            text: 'P',
            width: 28.w,
            color: AppColors.grey929292,
            textAlign: TextAlign.center,
            textSize: 16.spMin,
          ),
          TableText(
            text: 'GD',
            width: 36.w,
            color: AppColors.grey929292,
            textAlign: TextAlign.center,
            textSize: 16.spMin,
          ).paddingOnly(right: 5),
          TableText(
            text: 'Pts',
            width: 30.w,
            color: AppColors.grey929292,
            textAlign: TextAlign.end,
            textSize: 16.spMin,
          ),
        ],
      ),
    );
  }
}

class _StandingRow extends StatelessWidget {
  final StandingTeam team;
  const _StandingRow({required this.team});

  @override
  Widget build(BuildContext context) {
    final rowColor = team.isHighlighted
        ? AppColors.amaranth.withValues(alpha: .59)
        : AppColors.transparent;

    return Container(
      height: 35.h,
      decoration: BoxDecoration(
        color: rowColor,
        border: team.isHighlighted
            ? null
            : Border(
                bottom: BorderSide(
                  color: AppColors.white.withValues(alpha: 0.07),
                  width: 0.8,
                ),
              ),
      ),
      child: Row(
        children: [
          TableText(
            text: team.rank.toString(),
            color: team.isHighlighted ? AppColors.white : AppColors.grey929292,
            textAlign: TextAlign.center,
          ).paddingOnly(left: 5.w),
          xWidth(25.w),
          Expanded(
            child: Row(
              children: [
                if (team.imagePath.isEmpty)
                  AppAssets.imagesManchester.png(width: 17.w, height: 17.w)
                else
                  CustomCacheNetworkImage(
                    img: team.imagePath,
                    width: 17.w,
                    height: 17.w,
                    shape: ImageShape.circle,
                    fit: BoxFit.cover,
                  ),
                xWidth(6.w),
                Expanded(
                  child: AppText(
                    text: team.name,
                    textSize: 14.spMin,
                    fontWeight: FontWeight.w600,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                ),
              ],
            ),
          ),
          TableText(
            text: team.played.toString(),
            width: 28.w,
            textAlign: TextAlign.center,
            color: AppColors.grey929292,
          ),
          TableText(
            text: team.goalDifference > 0
                ? team.goalDifference.toString()
                : team.goalDifference.toString(),
            width: 36.w,
            textAlign: TextAlign.center,
            color: AppColors.grey929292,
          ),
          TableText(
            text: team.points.toString(),
            width: 30.w,
            textAlign: TextAlign.end,
            color: AppColors.grey929292,
          ).paddingOnly(right: 5),
        ],
      ),
    );
  }
}

class TableText extends StatelessWidget {
  final String text;
  final double? width;
  final Color color;
  final TextAlign textAlign;
  final double? textSize;

  const TableText({
    super.key,
    required this.text,
    this.width,
    this.color = AppColors.white,
    this.textAlign = TextAlign.start,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    final child = AppText(
      text: text,
      color: color,
      fontWeight: FontWeight.w500,
      fontFamily: AppStrings.fontFamilyManrope,
      textAlign: textAlign,
      textSize: textSize ?? 14.spMin,
      maxlines: 1,
    );
    if (width == null) return child;
    return SizedBox(width: width, child: child);
  }
}

Widget actionButtons({int? fixtureID}) {
  final matchController = Get.find<MatchDetailController>();
  final isMatchCompleted =
      matchController.matchTimeStatus == MatchTimeStatus.completed;
  return Row(
    children: [
      Expanded(
        child: InkWell(
          onTap: () async {
            if (isMatchCompleted) {
              await matchController.leaderBoard(matchId: fixtureID?.toString());
              return;
            }
            final controller = Get.isRegistered<VoteBestPlayerController>()
                ? Get.find<VoteBestPlayerController>()
                : Get.put(VoteBestPlayerController());
            await controller.playerListing(
              fixtureID: fixtureID?.toString(),
              teamID: "",
              type: VotePlayerType.best,
            );
          },
          borderRadius: BorderRadius.circular(12.r),
          child: ActionButton(
            title: isMatchCompleted
                ? 'View Player Leaderboard'
                : 'Vote Best Player',
            backgroundColor: AppColors.amaranth,
            borderColor: AppColors.amaranth,
            textColor: AppColors.white,
          ),
        ),
      ),
      if (!isMatchCompleted) xWidth(12.w),
      if (!isMatchCompleted)
        Expanded(
          child: InkWell(
            onTap: () async {
              final controller = Get.isRegistered<VoteBestPlayerController>()
                  ? Get.find<VoteBestPlayerController>()
                  : Get.put(VoteBestPlayerController());
              await controller.playerListing(
                fixtureID: fixtureID?.toString(),
                teamID: "",
                type: VotePlayerType.worst,
              );
            },
            borderRadius: BorderRadius.circular(12.r),
            child: ActionButton(
              title: 'Vote Worst Player',
              backgroundColor: AppColors.transparent,
              borderColor: AppColors.amaranth,
              textColor: AppColors.redFF2C32,
            ),
          ),
        ),
    ],
  );
}

const List<StandingTeam> defaultStandingTeams = [
  StandingTeam(
    rank: 1,
    name: 'Manchester City',
    played: 38,
    goalDifference: 62,
    points: 91,
  ),
  StandingTeam(
    rank: 2,
    name: 'Arsenal',
    played: 38,
    goalDifference: 46,
    points: 86,
  ),
  StandingTeam(
    rank: 3,
    name: 'Liverpool',
    played: 38,
    goalDifference: 41,
    points: 82,
  ),
  StandingTeam(
    rank: 4,
    name: 'Aston Villa',
    played: 38,
    goalDifference: 15,
    points: 68,
  ),
  StandingTeam(
    rank: 5,
    name: 'Tottenham',
    played: 38,
    goalDifference: 13,
    points: 60,
  ),
  StandingTeam(
    rank: 6,
    name: 'Manchester United',
    played: 38,
    goalDifference: -3,
    points: 60,
    isHighlighted: true,
  ),
  StandingTeam(
    rank: 7,
    name: 'Newcastle',
    played: 38,
    goalDifference: -15,
    points: 57,
  ),
];
