import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_info_card.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/models/over_view_model.dart' as overview;
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';
import 'package:sportbetting/app/modules/vote_best_player/vote_screen/vote_best_player_controller.dart';
import '../../../common_widget/common_action_button.dart';
import '../../../common_widget/standing_shimmer.dart';

class OverviewWidger extends StatefulWidget {
  const OverviewWidger({super.key});

  @override
  State<OverviewWidger> createState() => _OverviewWidgerState();
}

class _OverviewWidgerState extends State<OverviewWidger> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = Get.find<MatchDetailController>();
      final fixtureId = controller.matchDetailModel?.data?.id?.toString();
      final loadedFixtureId = controller.overviewModel?.data?.fixture?.id
          ?.toString();

      if (fixtureId != null &&
          fixtureId.isNotEmpty &&
          loadedFixtureId != fixtureId &&
          !controller.isOverview) {
        controller.overViewCall(id: fixtureId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MatchDetailController>(
      builder: (controller) {
        if (controller.isOverview) {
          return StandingShimmer().paddingSymmetric(horizontal: 15.w);
        }

        final data = controller.overviewModel?.data;
        final goals = data?.goals ?? <overview.Goals>[];
        final cards = data?.cards ?? <overview.Cards>[];
        final matchInfo = data?.matchInfo;
        final hasMatchInfo =
            matchInfo != null &&
            (_displayValue(matchInfo.referee).isNotEmpty ||
                _displayValue(matchInfo.attendance).isNotEmpty ||
                _displayValue(matchInfo.weather).isNotEmpty);
        final hasOverviewData =
            goals.isNotEmpty || cards.isNotEmpty || hasMatchInfo;

        if (!hasOverviewData) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 100.h),
            child: const Center(
              child: AppText(
                text: 'No overview data available',
                color: AppColors.grey929292,
              ),
            ),
          );
        }

        return Column(
          children: [
            if (goals.isNotEmpty) ...[
              _GoalSection(goals: goals),
              yHeight(12.h),
            ],
            if (cards.isNotEmpty) ...[
              _CardSection(cards: cards),
              yHeight(12.h),
            ],
            if (hasMatchInfo) _MatchInfoSection(matchInfo: matchInfo),
            yHeight(10.h),
            actionButtons(fixtureID: data?.fixture?.id),
          ],
        );
      },
    );
  }
}

class _GoalSection extends StatelessWidget {
  final List<overview.Goals> goals;

  const _GoalSection({required this.goals});

  @override
  Widget build(BuildContext context) {
    return CommonInfoCard(
      title: 'GOAL',
      child: Column(
        children: [
          for (final goal in goals)
            _GoalRow(
              minute: _displayMinute(goal.displayMinute, goal.minute),
              player:
                  goal.playerName ??
                  goal.player?.displayName ??
                  goal.player?.name ??
                  'Unknown player',
              team: goal.teamName ?? goal.team?.name ?? 'Unknown team',
              score: goal.score ?? '-',
            ),
        ],
      ),
    );
  }
}

class _GoalRow extends StatelessWidget {
  final String minute;
  final String player;
  final String team;
  final String score;

  const _GoalRow({
    required this.minute,
    required this.player,
    required this.team,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 44.w,
          child: AppText(
            text: minute,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ),
        xWidth(10.w),
        Icon(
          Icons.sports_soccer_rounded,
          color: AppColors.white,
          size: 16.spMin,
        ),
        xWidth(10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: player,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
                maxlines: 1,
              ),
              AppText(
                text: team,
                color: AppColors.grey929292,
                textSize: 12.spMin,
                fontWeight: FontWeight.w500,
                fontFamily: AppStrings.fontFamilyManrope,
                maxlines: 1,
              ),
            ],
          ),
        ),
        SizedBox(
          width: 38.w,
          child: AppText(
            text: score,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
            textAlign: TextAlign.end,
            maxlines: 1,
          ),
        ),
      ],
    ).paddingSymmetric(vertical: 5);
  }
}

class _CardSection extends StatelessWidget {
  final List<overview.Cards> cards;

  const _CardSection({required this.cards});

  @override
  Widget build(BuildContext context) {
    return CommonInfoCard(
      title: 'CARD',
      child: Column(
        children: [
          for (final card in cards)
            _CardRow(
              minute: _displayMinute(card.displayMinute, card.minute),
              player:
                  card.playerName ??
                  card.player?.displayName ??
                  card.player?.name ??
                  'Unknown player',
              team: card.teamName ?? card.team?.name ?? 'Unknown team',
              color: _cardColor(card.typeName),
            ),
        ],
      ),
    );
  }
}

class _CardRow extends StatelessWidget {
  final String minute;
  final String player;
  final String team;
  final Color color;

  const _CardRow({
    required this.minute,
    required this.player,
    required this.team,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 44.w,
          child: AppText(
            text: minute,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ),
        xWidth(10.w),
        Container(width: 10.w, height: 12.h, color: color),
        xWidth(12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: player,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
                maxlines: 1,
              ),
              yHeight(2.h),
              AppText(
                text: team,
                color: AppColors.grey929292,
                textSize: 12.spMin,
                fontWeight: FontWeight.w500,
                fontFamily: AppStrings.fontFamilyManrope,
                maxlines: 1,
              ),
            ],
          ),
        ),
      ],
    ).paddingOnly(bottom: 10.h);
  }
}

class _MatchInfoSection extends StatelessWidget {
  final overview.MatchInfo matchInfo;

  const _MatchInfoSection({required this.matchInfo});

  @override
  Widget build(BuildContext context) {
    final rows = <({String label, String value})>[
      (label: 'Referee', value: _displayValue(matchInfo.referee)),
      (label: 'Attendance', value: _displayValue(matchInfo.attendance)),
      (label: 'Weather', value: _displayValue(matchInfo.weather)),
    ].where((row) => row.value.isNotEmpty).toList();

    if (rows.isEmpty) return const SizedBox.shrink();

    return CommonInfoCard(
      title: 'MATCH INFO',
      child: Column(
        children: [
          for (final row in rows)
            _MatchInfoRow(label: row.label, value: row.value),
        ],
      ),
    );
  }
}

class _MatchInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _MatchInfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 17.h),
      child: Row(
        children: [
          AppText(
            text: label,
            color: AppColors.grey929292,
            fontWeight: FontWeight.w500,
            fontFamily: AppStrings.fontFamilyManrope,
            maxlines: 1,
          ),
          const Spacer(),
          AppText(
            text: value,
            fontWeight: FontWeight.w600,
            fontFamily: AppStrings.fontFamilyManrope,
            maxlines: 1,
          ),
        ],
      ),
    );
  }
}

String _displayMinute(String? displayMinute, int? minute) {
  final value = displayMinute?.trim();
  if (value != null && value.isNotEmpty) {
    return value.endsWith("'") ? value : "$value'";
  }
  return minute == null ? '-' : "$minute'";
}

Color _cardColor(String? typeName) {
  final type = typeName?.toLowerCase() ?? '';
  return type.contains('red') ? AppColors.redFF2C32 : AppColors.yellowFDC700;
}

String _displayValue(dynamic value) {
  if (value == null) return '';
  if (value is Map) {
    for (final key in const ['name', 'display_name', 'value', 'description']) {
      final nestedValue = value[key];
      if (nestedValue != null && nestedValue.toString().trim().isNotEmpty) {
        return nestedValue.toString();
      }
    }
  }
  return value.toString().trim();
}

Padding actionButtons({int? fixtureID}) {
  final matchController = Get.find<MatchDetailController>();
  final isMatchCompleted =
      matchController.matchTimeStatus == MatchTimeStatus.completed;
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 15.w),
    child: Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () async {
              if (isMatchCompleted) {
                await matchController.leaderBoard(
                  matchId: fixtureID?.toString(),
                );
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
            child: GestureDetector(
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
              child: ActionButton(
                title: 'Vote Worst Player',
                backgroundColor: AppColors.transparent,
                borderColor: AppColors.amaranth,
                textColor: AppColors.redFF2C32,
              ),
            ),
          ),
      ],
    ),
  );
}
