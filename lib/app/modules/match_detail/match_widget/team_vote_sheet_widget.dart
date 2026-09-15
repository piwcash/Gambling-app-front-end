import 'package:sportbetting/app/models/odd_winning_percentage_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/betting_preview_view.dart';

class _TeamVoteSheetWidgetState extends State<TeamVoteSheetWidget> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    if (widget.teams.isEmpty) {
      selectedIndex = 0;
      return;
    }

    selectedIndex = widget.initialSelectedIndex.clamp(
      0,
      widget.teams.length - 1,
    );
  }

  @override
  Widget build(BuildContext context) {
    final odds = widget.odds?.data;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(15.w, 21.h, 15.w, 20.h),
      decoration: BoxDecoration(
        color: const Color(0xFF060B0F),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(color: AppColors.white.withValues(alpha: .08)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: 'Match Betting',
                color: AppColors.white,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              yHeight(10.h),
              for (var index = 0; index < widget.teams.length; index++) ...[
                _TeamVoteTile(
                  team: widget.teams[index],
                  isSelected: selectedIndex == index,
                  onTap: () => setState(() => selectedIndex = index),
                ),
                if (index != widget.teams.length - 1) SizedBox(height: 9.h),
              ],
              // Add this section for odd winning percentages section
              yHeight(15.h),

              if (odds != null) ...[
                AppText(
                  text:
                      'Home team has a ${odds.homeWin?.percentage ?? "—"}% chance of winning, based on ${odds.homeWin?.betCount ?? 0} bets. '
                      'Away team has a ${odds.awayWin?.percentage ?? "—"}% chance of winning, based on ${odds.awayWin?.betCount ?? 0} bets. '
                      'There is a ${odds.tie?.percentage ?? "—"}% chance of a tie, based on ${odds.tie?.betCount ?? 0} bets. '
                      'A total of ${odds.totalBets ?? 0} bets have been placed. '
                      'The cost per bet is ${odds.betCost?.toString() ?? "—"}.',
                  color: AppColors.white,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.5,
                  textSize: 13.spMin,
                  maxlines: 5,
                  textAlign: TextAlign.center,
                ),

                yHeight(13.h),
              ],
              // Jackpot And Versus
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () =>
                          Get.to(() => const BettingPreviewView(jackpot: true)),
                      icon: const Icon(Icons.emoji_events_outlined),
                      label: const Text('Jackpot'),
                    ),
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Get.to(
                        () => BettingPreviewView(
                          jackpot: false,
                          fixtureId: widget.fixtureId,
                          teamId: widget.teams.isEmpty
                              ? null
                              : int.tryParse(
                                  widget.teams[selectedIndex].teamId ?? '',
                                ),
                        ),
                      ),
                      icon: const Icon(Icons.people_outline),
                      label: const Text('Versus'),
                    ),
                  ),
                ],
              ),
              yHeight(15.h),
              Row(
                children: [
                  Expanded(
                    child: CommonButton(
                      title: 'Cancel',
                      backgroundColor: AppColors.black0D1114,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CommonButton(
                      title: 'Confirm Vote',
                      backgroundColor: AppColors.amaranth,
                      onPressed: widget.teams.isEmpty
                          ? null
                          : () {
                              final selectedTeam = widget.teams[selectedIndex];
                              if (widget.onConfirmVote != null) {
                                widget.onConfirmVote!(selectedTeam);
                              } else {
                                Navigator.of(context).pop();
                              }
                            },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TeamVoteOption {
  final String? teamId;
  final String name;
  final String shortCode;
  final String icon;

  const TeamVoteOption({
    this.teamId,
    required this.name,
    required this.shortCode,
    required this.icon,
  });
}

class TeamVoteSheetWidget extends StatefulWidget {
  final OddWinningPercentageModel? odds;
  final String? fixtureId;
  final List<TeamVoteOption> teams;
  final int initialSelectedIndex;
  final ValueChanged<TeamVoteOption>? onConfirmVote;

  const TeamVoteSheetWidget({
    super.key,
    this.odds,
    this.fixtureId,
    this.teams = const [
      TeamVoteOption(
        name: 'Man United',
        shortCode: 'MUN',
        icon: AppAssets.iconsManchester,
      ),
      TeamVoteOption(
        name: 'Arsenal',
        shortCode: 'ARS',
        icon: AppAssets.iconsFcBayern,
      ),
    ],
    this.initialSelectedIndex = 0,
    this.onConfirmVote,
  });

  @override
  State<TeamVoteSheetWidget> createState() => _TeamVoteSheetWidgetState();
}

class _TeamVoteTile extends StatelessWidget {
  final TeamVoteOption team;
  final bool isSelected;
  final VoidCallback onTap;

  const _TeamVoteTile({
    required this.team,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      splashColor: AppColors.transparent,
      highlightColor: AppColors.transparent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 65.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.black1C2024.withValues(alpha: .72),
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    AppColors.amaranth.withValues(alpha: .34),
                    const Color(0xFF16070A),
                    AppColors.black0D1114,
                  ],
                )
              : null,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected
                ? AppColors.amaranth.withValues(alpha: .32)
                : AppColors.white.withValues(alpha: .07),
          ),
        ),
        child: Row(
          children: [
            _TeamIcon(path: team.icon),
            xWidth(12.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: team.name,
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                  SizedBox(height: 2.h),
                  AppText(
                    text: team.shortCode,
                    textSize: 18.spMin,
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                width: 18.w,
                height: 18.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.green00C951, width: 1.2),
                ),
                child: Icon(
                  Icons.check,
                  size: 12.spMin,
                  color: AppColors.green00C951,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TeamIcon extends StatelessWidget {
  final String path;

  const _TeamIcon({required this.path});

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) {
      return const Icon(Icons.sports_soccer, color: Colors.white, size: 42);
    }
    if (path.startsWith('http')) {
      return CustomCacheNetworkImage(
        img: path,
        width: 45.w,
        height: 45.w,
        shape: ImageShape.circle,
        fit: BoxFit.cover,
      );
    }

    if (path.toLowerCase().endsWith('.svg')) {
      return path.svg(width: 42.w, height: 42.w);
    }
    return path.png(width: 42.w, height: 42.w, fit: BoxFit.contain);
  }
}

Future<T?> showTeamVoteSheet<T>({
  required BuildContext context,
  OddWinningPercentageModel? odds,
  String? fixtureId,
  List<TeamVoteOption>? teams,
  int initialSelectedIndex = 0,
  ValueChanged<TeamVoteOption>? onConfirmVote,
}) {
  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: AppColors.transparent,
    barrierColor: AppColors.black.withValues(alpha: .72),
    isScrollControlled: true,
    builder: (_) => TeamVoteSheetWidget(
      odds: odds,
      fixtureId: fixtureId,
      teams:
          teams ??
          const [
            TeamVoteOption(
              name: 'Man United',
              shortCode: 'MUN',
              icon: AppAssets.iconsManchester,
            ),
            TeamVoteOption(
              name: 'Arsenal',
              shortCode: 'ARS',
              icon: AppAssets.iconsFcBayern,
            ),
          ],
      initialSelectedIndex: initialSelectedIndex,
      onConfirmVote: onConfirmVote,
    ),
  );
}
