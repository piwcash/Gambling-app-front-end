import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_info_card.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

import '../../../common_widget/common_action_button.dart';

class OverviewWidger extends StatelessWidget {
  const OverviewWidger({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _GoalSection(),
        yHeight(12.h),
        _CardSection(),
        yHeight(12.h),
        _MatchInfoSection(),
        yHeight(18.h),
        const _ActionButtons(),
      ],
    );
  }
}

class _GoalSection extends StatelessWidget {
  const _GoalSection();

  @override
  Widget build(BuildContext context) {
    return CommonInfoCard(
      title: 'GOAL',
      child: const Column(
        children: [
          _GoalRow(
            minute: "12'",
            player: 'R. Hejlund',
            team: 'Man United',
            score: '1 - 0',
          ),
          _GoalRow(
            minute: "45+2'",
            player: 'Bruno Fernandes',
            team: 'Man United',
            score: '2 - 0',
          ),
          _GoalRow(
            minute: "65'",
            player: 'B. Saka',
            team: 'Arsenal',
            score: '1 - 1',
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
  const _CardSection();

  @override
  Widget build(BuildContext context) {
    return CommonInfoCard(
      title: 'CARD',
      child: const Column(
        children: [
          _YellowCardRow(minute: "35'", player: 'Casemira', team: 'Man United'),
          _YellowCardRow(minute: "35'", player: 'T. Partey', team: 'Arsenal'),
        ],
      ),
    );
  }
}

class _YellowCardRow extends StatelessWidget {
  final String minute;
  final String player;
  final String team;

  const _YellowCardRow({
    required this.minute,
    required this.player,
    required this.team,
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
        Container(width: 10.w, height: 12.h, color: AppColors.yellowFDC700),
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
  const _MatchInfoSection();

  @override
  Widget build(BuildContext context) {
    return CommonInfoCard(
      title: 'MATCH INFO',
      child: const Column(
        children: [
          _MatchInfoRow(label: 'Referee', value: 'M. Oliver'),
          _MatchInfoRow(label: 'Attendance', value: '73,526'),
          _MatchInfoRow(label: 'Weather', value: '16°C, Cloudy'),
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

class _ActionButtons extends StatelessWidget {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          Expanded(
            child: ActionButton(
              title: 'Vote Best Player',
              backgroundColor: AppColors.amaranth,
              borderColor: AppColors.amaranth,
              textColor: AppColors.white,
            ),
          ),
          xWidth(12.w),
          Expanded(
            child: ActionButton(
              title: 'Vote Worst Player',
              backgroundColor: AppColors.transparent,
              borderColor: AppColors.amaranth,
              textColor: AppColors.redFF2C32,
            ),
          ),
        ],
      ),
    );
  }
}
