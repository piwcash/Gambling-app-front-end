import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/comon_date_selector.dart';
import 'package:sportbetting/app/common_widget/home_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

import '../../common/storage/user_storage.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(15.w, 5.h, 15.w, 108.h),
          children: [
            HomeHeader(
              userName: UserStorage.getUser()?.data?.fullName ?? "",
              subtitle: AppStrings.greatSeeyouback,
              totalVotes: 120,
            ),
            yHeight(15.h),
            monthHeader(),
            yHeight(12.h),
            dateRange(),
            yHeight(20.h),
            Obx(() => matchTabs(controller, controller.selectedMatchTab.value)),
            yHeight(15.h),
            AppText(
              text: AppStrings.liveMatch,
              color: AppColors.grey929292,
              fontFamily: AppStrings.fontFamilyManrope,
              fontWeight: FontWeight.w500,
            ),
            yHeight(10.h),
            Obx(() => _MatchList(matches: controller.selectedMatches)),
          ],
        ),
      ),
    );
  }
}

Widget monthHeader() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      AppText(
        text: 'May 2026',
        textSize: 20.spMin,
        color: AppColors.whiteFCFDFD,
        fontWeight: FontWeight.w700,
        fontFamily: AppStrings.fontFamilyManrope,
      ),
      const Spacer(),
      AppAssets.iconsCalendar.svg(width: 20.w),
    ],
  );
}

CommonDateSelector dateRange() {
  return CommonDateSelector(
    dates: const [
      CommonDateItem(day: 'Tue', number: '05'),
      CommonDateItem(day: 'Wed', number: '06'),
      CommonDateItem(day: 'Thu', number: '07'),
      CommonDateItem(day: 'Fri', number: '08', selected: true),
      CommonDateItem(day: 'Sat', number: '09'),
      CommonDateItem(day: 'Sun', number: '10'),
    ],
    onDateTap: (date) {
      debugPrint(date.number);
    },
  );
}

Widget matchTabs(HomeController controller, int selectedIndex) {
  return Container(
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(color: AppColors.white.withValues(alpha: 0.09)),
      ),
    ),
    child: Row(
      children: [
        _MatchTab(
          label: 'Live (${controller.liveCount})',
          selected: selectedIndex == 0,
          onTap: () => controller.selectMatchTab(0),
        ),
        _MatchTab(
          label: 'Upcoming (${controller.upcomingCount})',
          selected: selectedIndex == 1,
          onTap: () => controller.selectMatchTab(1),
        ),
        _MatchTab(
          label: 'Completed (${controller.completedCount})',
          selected: selectedIndex == 2,
          onTap: () => controller.selectMatchTab(2),
        ),
      ],
    ),
  );
}

class _MatchTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _MatchTab({
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: AppColors.transparent,
        highlightColor: AppColors.transparent,
        child: Column(
          children: [
            AppText(
              text: label,
              color: selected ? AppColors.white : AppColors.grey929292,
              fontWeight: FontWeight.w700,
              fontFamily: AppStrings.fontFamilyManrope,
              textAlign: TextAlign.center,
            ),
            yHeight(8.h),
            Container(
              height: 1.3,
              color: selected ? AppColors.amaranth : AppColors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

class _MatchList extends StatelessWidget {
  final List<HomeMatchModel> matches;
  const _MatchList({required this.matches});

  @override
  Widget build(BuildContext context) {
    if (matches.isEmpty) {
      return Container(
        height: 130.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.black0D1114,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
        ),
        child: AppText(
          text: 'No matches found',
          color: AppColors.grey929292,
          textSize: 14.spMin,
          fontWeight: FontWeight.w500,
        ),
      );
    }

    return Column(
      children: [
        for (final match in matches) ...[
          _MatchCard(match: match),
          if (match != matches.last) yHeight(14.h),
        ],
      ],
    );
  }
}

class _MatchCard extends StatelessWidget {
  final HomeMatchModel match;

  const _MatchCard({required this.match});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: InkWell(
        onTap: () => Get.toNamed(Routes.MATCH_DETAIL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppText(
                  text: match.league,
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
                const Spacer(),
                AppAssets.iconsLive.svg(),
              ],
            ),
            yHeight(14.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _TeamColumn(
                  name: match.homeTeam,
                  logo: match.homeLogo,
                  alignment: CrossAxisAlignment.center,
                ),
                _ScoreColumn(match: match),
                _TeamColumn(
                  name: match.awayTeam,
                  logo: match.awayLogo,
                  alignment: CrossAxisAlignment.center,
                ),
              ],
            ),
            yHeight(12.h),
            match.hasVoted
                ? _VoteResult(match: match)
                : CommonButton(
                    height: 40,
                    title: "Vote",
                    textSize: 14.spMin,
                    borderRadius: 8,
                  ),
          ],
        ),
      ),
    );
  }
}

class _TeamColumn extends StatelessWidget {
  final String name;
  final TeamLogoType logo;
  final CrossAxisAlignment alignment;

  const _TeamColumn({
    required this.name,
    required this.logo,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        _TeamLogo(type: logo),
        yHeight(8.h),
        AppText(
          text: name,
          fontWeight: FontWeight.w700,
          fontFamily: AppStrings.fontFamilyManrope,
          maxlines: 1,
        ),
      ],
    );
  }
}

class _ScoreColumn extends StatelessWidget {
  final HomeMatchModel match;
  const _ScoreColumn({required this.match});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppText(
          text: '${match.homeScore}  -  ${match.awayScore}',
          textSize: 32.spMin,
          fontWeight: FontWeight.w700,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
        yHeight(8.h),
        AppText(
          text: match.matchTime,
          color: AppColors.grey929292,
          textSize: 14.spMin,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      ],
    );
  }
}

class _TeamLogo extends StatelessWidget {
  final TeamLogoType type;

  const _TeamLogo({required this.type});

  @override
  Widget build(BuildContext context) {
    final asset = switch (type) {
      TeamLogoType.manchester => AppAssets.iconsManchester,
      TeamLogoType.arsenal => AppAssets.iconsManchester,
      TeamLogoType.realMadrid => AppAssets.iconsRealMedrid,
      TeamLogoType.bayern => AppAssets.iconsFcBayern,
    };

    return _AssetTeamLogo(asset: asset);
  }
}

class _AssetTeamLogo extends StatelessWidget {
  final String asset;

  const _AssetTeamLogo({required this.asset});

  @override
  Widget build(BuildContext context) {
    final size = 50.w;
    if (!asset.toLowerCase().endsWith('.svg')) {
      return asset.png(width: size, height: size, fit: BoxFit.contain);
    }
    return FutureBuilder<ImageProvider?>(
      future: _loadEmbeddedSvgImage(asset),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null) {
          return Image(
            image: snapshot.data!,
            width: size,
            height: size,
            fit: BoxFit.contain,
          );
        }
        if (snapshot.connectionState == ConnectionState.done) {
          return asset.svg(width: size, height: size);
        }

        return SizedBox(width: size, height: size);
      },
    );
  }

  Future<ImageProvider?> _loadEmbeddedSvgImage(String assetPath) async {
    final svg = await rootBundle.loadString(assetPath);
    final match = RegExp(r'base64,([^"]+)').firstMatch(svg);
    if (match == null) return null;
    return MemoryImage(base64Decode(match.group(1)!));
  }
}

class _VoteResult extends StatelessWidget {
  final HomeMatchModel match;
  const _VoteResult({required this.match});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(7.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: 'You voted',
            color: AppColors.grey929292,
            textSize: 14.spMin,
            fontWeight: FontWeight.w500,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
          yHeight(8.h),
          Row(
            children: [
              AppText(
                text: '${match.homeVotePercent}%',
                textSize: 14.spMin,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              xWidth(10.w),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(3.r),
                  child: LinearProgressIndicator(
                    minHeight: 4.h,
                    value: match.homeVotePercent / 100,
                    backgroundColor: AppColors.black.withValues(alpha: 0.34),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.amaranth,
                    ),
                  ),
                ),
              ),
              xWidth(10.w),
              AppText(
                text: '${match.awayVotePercent}%',
                textSize: 14.spMin,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
