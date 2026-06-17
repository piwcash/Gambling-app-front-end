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
          return Column(
            children: [
              if (controller.isStatistic) ...{
                StandingShimmer(),
              } else ...{
                for (final item in items) ...[
                  _StaticRow(item: item),
                  yHeight(15.h),
                ],
                yHeight(10.h),
                _ActionButtons(
                  onBestPlayerTap: onBestPlayerTap,
                  onWorstPlayerTap: onWorstPlayerTap,
                ),
              },
            ],
          );
        },
      ),
    );
  }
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
        yHeight(8.h),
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

class _ActionButtons extends StatelessWidget {
  final VoidCallback? onBestPlayerTap;
  final VoidCallback? onWorstPlayerTap;

  const _ActionButtons({this.onBestPlayerTap, this.onWorstPlayerTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: onBestPlayerTap,
            borderRadius: BorderRadius.circular(12.r),
            child: ActionButton(
              title: 'Vote Best Player',
              backgroundColor: AppColors.amaranth,
              borderColor: AppColors.amaranth,
              textColor: AppColors.white,
            ),
          ),
        ),
        xWidth(12.w),
        Expanded(
          child: InkWell(
            onTap: onWorstPlayerTap,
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
    homeValue: '56%',
    awayValue: '44%',
    indicatorStart: 0.27,
    indicatorWidth: 0.46,
  ),
  MatchStaticItem(
    title: 'Shots',
    homeValue: '14',
    awayValue: '9',
    indicatorStart: 0.11,
    indicatorWidth: 0.70,
  ),
  MatchStaticItem(
    title: 'Shots on target',
    homeValue: '6',
    awayValue: '4',
    indicatorStart: 0.05,
    indicatorWidth: 0.49,
  ),
  MatchStaticItem(
    title: 'Corners',
    homeValue: '6',
    awayValue: '3',
    indicatorStart: 0.05,
    indicatorWidth: 0.49,
  ),
  MatchStaticItem(
    title: 'Fouls',
    homeValue: '12',
    awayValue: '10',
    indicatorStart: 0.05,
    indicatorWidth: 0.30,
  ),
  MatchStaticItem(
    title: 'Red Cards',
    homeValue: '0',
    awayValue: '0',
    indicatorStart: 0.48,
    indicatorWidth: 0.05,
  ),
  MatchStaticItem(
    title: 'Passes',
    homeValue: '512',
    awayValue: '412',
    indicatorStart: 0.07,
    indicatorWidth: 0.40,
  ),
  MatchStaticItem(
    title: 'Pass Accuracy',
    homeValue: '86%',
    awayValue: '81%',
    indicatorStart: 0.07,
    indicatorWidth: 0.40,
  ),
];
