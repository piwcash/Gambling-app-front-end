import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_action_button.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';

import '../../../common_widget/standing_shimmer.dart';
import '../../vote_best_player/vote_screen/vote_best_player_controller.dart';

class StaticsWidget extends StatelessWidget {
  final List<MatchStaticItem> items;
  final VoidCallback? onBestPlayerTap;
  final VoidCallback? onWorstPlayerTap;

  const StaticsWidget({
    super.key,
    this.items = defaultMatchStatics,
    this.onBestPlayerTap,
    this.onWorstPlayerTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: GetBuilder<MatchDetailController>(
        builder: (controller) {
          final statisticItems =
              controller.statisticModel?.data?.statistics
                  ?.map(
                    (statistic) => MatchStaticItem(
                      title: statistic.label ?? statistic.key ?? '',
                      homeValue:
                          statistic.homeValue ??
                          statistic.homeRawValue?.toString() ??
                          '0',
                      awayValue:
                          statistic.awayValue ??
                          statistic.awayRawValue?.toString() ??
                          '0',
                      indicatorStart: 0,
                      indicatorWidth: _statisticProgress(
                        statistic.homePercentage,
                        statistic.homeRawValue,
                        statistic.awayRawValue,
                      ),
                    ),
                  )
                  .toList() ??
              <MatchStaticItem>[];

          return Column(
            children: [
              if (controller.isStatistic) ...{
                StandingShimmer(),
              } else ...{
                for (final item in statisticItems) ...[
                  _StaticRow(item: item),
                  yHeight(15.h),
                ],
                yHeight(10.h),
                actionButtons(
                  fixtureID: controller.statisticModel?.data?.fixtureId,
                ),
              },
            ],
          );
        },
      ),
    );
  }
}

double _statisticProgress(
  String? percentage,
  int? homeRawValue,
  int? awayRawValue,
) {
  final parsedPercentage = double.tryParse(
    percentage?.replaceAll('%', '').trim() ?? '',
  );
  if (parsedPercentage != null) {
    return (parsedPercentage / 100).clamp(0.0, 1.0);
  }
  final total = (homeRawValue ?? 0) + (awayRawValue ?? 0);

  if (total == 0) return 0;

  return ((homeRawValue ?? 0) / total).clamp(0.0, 1.0);
}

class _StaticRow extends StatelessWidget {
  final MatchStaticItem item;

  const _StaticRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 16.h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: AppText(
                  text: item.homeValue,
                  textSize: 14.spMin,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
              ),
              AppText(
                text: item.title,
                color: AppColors.grey929292,
                textSize: 14.spMin,
                fontWeight: FontWeight.w500,
                fontFamily: AppStrings.fontFamilyManrope,
                maxlines: 1,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: AppText(
                  text: item.awayValue,
                  textSize: 15.spMin,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
              ),
            ],
          ),
        ),
        yHeight(10.h),
        _StaticProgressBar(
          start: item.indicatorStart,
          width: item.indicatorWidth,
        ),
      ],
    );
  }
}

class _StaticProgressBar extends StatelessWidget {
  final double start;
  final double width;

  const _StaticProgressBar({required this.start, required this.width});

  @override
  Widget build(BuildContext context) {
    final safeStart = start.clamp(0.0, 1.0);
    final safeWidth = width.clamp(0.0, 1.0 - safeStart);

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: SizedBox(
        height: 5.h,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.12),
                    ),
                  ),
                ),
                Positioned(
                  left: constraints.maxWidth * safeStart,
                  width: constraints.maxWidth * safeWidth,
                  top: 0,
                  bottom: 0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: const DecoratedBox(
                      decoration: BoxDecoration(color: AppColors.amaranth),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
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

class MatchStaticItem {
  final String title;
  final String homeValue;
  final String awayValue;
  final double indicatorStart;
  final double indicatorWidth;

  const MatchStaticItem({
    required this.title,
    required this.homeValue,
    required this.awayValue,
    required this.indicatorStart,
    required this.indicatorWidth,
  });
}

const List<MatchStaticItem> defaultMatchStatics = [
  MatchStaticItem(
    title: 'Possession',
    homeValue: '0%',
    awayValue: '0%',
    indicatorStart: 0,
    indicatorWidth: 0,
  ),
];
