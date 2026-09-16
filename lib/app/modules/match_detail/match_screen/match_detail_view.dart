import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/live_status_card.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/lineup_widget.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/overview_widget.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/standings_widget.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/statics_widget.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/team_leader_board_widget.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/team_vote_sheet_widget.dart';
import '../../../common_widget/custom_cache_networking_image.dart';
import '../../jackpot_listing/jackpot_listing_controller.dart';
import 'match_detail_controller.dart';

class MatchDetailView extends GetView<MatchDetailController> {
  const MatchDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: ListView(
          children: [
            CommonHeader(
              title: AppStrings.matchDetails,
              actionWidget: Obx(
                () => GestureDetector(
                  onTap: () {
                    final data = controller.matchDetailModel?.data;
                    if (controller.isFavorite.value) {
                      controller.removeFavourite(
                        fixtureId: data?.id?.toString(),
                        teamId: data?.homeTeamId?.toString(),
                      );
                    } else {
                      controller.favoriteAdd(
                        fixtureId: data?.id,
                        teamIds: [
                          if (data?.homeTeamId != null) data!.homeTeamId!,
                          if (data?.awayTeamId != null) data!.awayTeamId!,
                        ],
                      );
                    }
                  },
                  child: controller.isFavorite.value
                      ? AppAssets.iconsFullFavourites.svg(
                          color: AppColors.amaranth,
                          width: 23.w,
                          height: 23.w,
                        )
                      : AppAssets.iconsFavourites.svg(
                          color: AppColors.amaranth,
                          width: 23.w,
                          height: 23.w,
                        ),
                ),
              ),
            ).paddingSymmetric(horizontal: 15.w, vertical: 10.h),
            leagueBar(),
            scoreHeader(),

            _winnerTeamButton(context).paddingSymmetric(horizontal: 15.w),

            yHeight(5.h),
            OutlinedButton.icon(
              onPressed: () async {
                final jackpotController =
                    Get.isRegistered<JackpotListingController>()
                    ? Get.find<JackpotListingController>()
                    : Get.put(JackpotListingController());
                await jackpotController.jackpotListCall();
              },
              icon: const Icon(Icons.emoji_events_outlined),
              label: const Text('View Jackpot'),
            ),
            yHeight(5.h),
            Obx(
              () => _MatchTabs(
                controller: controller,
                selectedIndex: controller.selectedTabIndex.value,
              ),
            ),
            yHeight(16.h),
            Obx(
              () => _SelectedTabBody(index: controller.selectedTabIndex.value),
            ),
          ],
        ),
      ),
    );
  }

  Widget leagueBar() {
    return Container(
      height: 42.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(color: AppColors.black0D1114),
      child: Row(
        children: [
          CustomCacheNetworkImage(
            img: controller.matchDetailModel?.data?.league?.imagePath ?? "",
            width: 10.w,
            height: 10.w,
            borderRadius: 0,
          ),
          xWidth(6.w),
          AppText(
            text:
                controller.matchDetailModel?.data?.league?.name ?? "Not Update",
            textSize: 18.spMin,
            fontWeight: FontWeight.w600,
            fontFamily: AppStrings.fontFamilyManrope,
            maxlines: 1,
          ),
          const Spacer(),
          matchStatusWidget(),
        ],
      ),
    );
  }

  Widget matchStatusWidget() {
    switch (controller.matchTimeStatus) {
      case MatchTimeStatus.upcoming:
        return const StatusBadge(text: 'UPCOMING');
      case MatchTimeStatus.live:
        return AppAssets.iconsLive.svg();
      case MatchTimeStatus.completed:
        return const StatusBadge(text: 'COMPLETED');
      case MatchTimeStatus.unknown:
        return const SizedBox.shrink();
    }
  }

  Widget _winnerTeamButton(BuildContext context) {
    final isMatchCompleted =
        controller.matchTimeStatus == MatchTimeStatus.completed;
    final data = controller.matchDetailModel?.data;
    return CommonButton(
      title: isMatchCompleted ? "View Team Leaderboard" : "Bet on Match",
      textSize: 13,
      height: 42,
      onPressed: isMatchCompleted
          ? () => Get.to(
              () => TeamLeaderBoardWidget(matchId: data?.id?.toString()),
            )
          : () async {
              await controller.oddWinningPercentageCall(
                fixtureId: data?.id?.toString(),
              );
              await controller.squadPlayerListingCall(
                fixtureId: data?.id?.toString(),
              );
              if (!context.mounted) return;
              showTeamVoteSheet(
                context: context,
                fixtureId: data?.id?.toString(),
                odds: controller.oddWinningPercentageModel,
                teams: [
                  TeamVoteOption(
                    teamId: data?.homeTeamId?.toString(),
                    name: data?.homeTeam?.name ?? "Not update",
                    shortCode: data?.homeTeam?.shortCode ?? "",
                    icon: data?.homeTeam?.imagePath ?? "",
                  ),
                  TeamVoteOption(
                    teamId: data?.awayTeamId?.toString(),
                    name: data?.awayTeam?.name ?? "Not update",
                    shortCode: data?.awayTeam?.shortCode ?? "",
                    icon: data?.awayTeam?.imagePath ?? "",
                  ),
                ],
                onConfirmVote: (team) => controller.teamVoteCall(
                  fixtureId: data?.id?.toString(),
                  teamId: team.teamId,
                ),
              );
            },
    );
  }

  Widget scoreHeader() {
    var data = controller.matchDetailModel?.data;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              teamScoreSide(
                name: data?.homeTeam?.name ?? "Not update",
                imageClub: data?.homeTeam?.imagePath ?? "",
              ),
              scoreBlock(
                homeScore: data?.homeScore ?? 0,
                awayScore: data?.awayScore ?? 0,
                staticCount: data?.statisticsCount ?? 0,
              ),
              teamScoreSide(
                name: data?.awayTeam?.name ?? "Not update",
                imageClub: data?.awayTeam?.imagePath ?? "",
              ),
            ],
          ),
          yHeight(10.h),
          AppText(
            text: _formatEasternTime(data?.startingAt ?? ""),
            color: AppColors.grey929292,
            fontWeight: FontWeight.w500,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
          yHeight(3.h),
          AppText(
            text: '${data?.venueName ?? ""}, ${data?.venueCityName ?? ""}',
            color: AppColors.grey929292,
            fontWeight: FontWeight.w500,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ],
      ),
    );
  }

  Widget teamScoreSide({String? name, String? imageClub}) {
    return Column(
      children: [
        CustomCacheNetworkImage(
          img: imageClub ?? "",
          width: 56.w,
          height: 56.w,
          shape: ImageShape.circle,
          fit: BoxFit.cover,
        ),
        yHeight(7.h),
        SizedBox(
          width: 100,
          child: AppText(
            text: name!,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
            maxlines: 2,
            textAlign: TextAlign.center,
            lineHeight: 1.4,
          ),
        ),
      ],
    );
  }
}

String _formatEasternTime(String startingAt) {
  if (startingAt.trim().isEmpty) return '';

  final dateTime = DateTime.tryParse(startingAt);
  if (dateTime == null) return startingAt;

  final apiDateTime = DateTime.utc(
    dateTime.year,
    dateTime.month,
    dateTime.day,
    dateTime.hour,
    dateTime.minute,
  );
  final isDaylightTime = _isEasternDaylightTime(apiDateTime);
  final easternDateTime = apiDateTime.add(
    Duration(hours: isDaylightTime ? -4 : -5),
  );
  final hour12 = easternDateTime.hour % 12 == 0
      ? 12
      : easternDateTime.hour % 12;
  final formattedHour = hour12.toString().padLeft(2, '0');
  final formattedMinute = easternDateTime.minute.toString().padLeft(2, '0');
  final period = easternDateTime.hour >= 12 ? 'PM' : 'AM';
  final day = easternDateTime.day.toString().padLeft(2, '0');
  final month = _monthName(easternDateTime.month);
  final year = easternDateTime.year;

  return '$day $month $year, $formattedHour:$formattedMinute $period';
}

String _monthName(int month) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return months[month - 1];
}

bool _isEasternDaylightTime(DateTime utcDateTime) {
  final dstStart = _secondSundayOfMarchUtc(utcDateTime.year);
  final dstEnd = _firstSundayOfNovemberUtc(utcDateTime.year);

  return !utcDateTime.isBefore(dstStart) && utcDateTime.isBefore(dstEnd);
}

DateTime _secondSundayOfMarchUtc(int year) {
  final marchFirst = DateTime.utc(year, DateTime.march);
  final daysUntilSunday = DateTime.sunday - marchFirst.weekday;
  final firstSunday = marchFirst.add(Duration(days: daysUntilSunday));
  final secondSunday = firstSunday.add(const Duration(days: 7));

  return DateTime.utc(year, DateTime.march, secondSunday.day, 7);
}

DateTime _firstSundayOfNovemberUtc(int year) {
  final novemberFirst = DateTime.utc(year, DateTime.november);
  final daysUntilSunday = (DateTime.sunday - novemberFirst.weekday + 7) % 7;
  final firstSunday = novemberFirst.add(Duration(days: daysUntilSunday));

  return DateTime.utc(year, DateTime.november, firstSunday.day, 6);
}

Widget scoreBlock({int? homeScore, int? awayScore, int? staticCount}) {
  return SizedBox(
    width: 96.w,
    child: Column(
      children: [
        AppText(
          text: '$homeScore  -  $awayScore',
          textSize: 32.spMin,
          color: AppColors.whiteFCFDFD,
          fontWeight: FontWeight.w700,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
        yHeight(8.h),
        AppText(
          text: "${staticCount ?? 0}",
          color: AppColors.grey929292,
          textSize: 14.spMin,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      ],
    ),
  ).paddingOnly(top: 5.h);
}

class _MatchTabs extends StatelessWidget {
  final MatchDetailController controller;
  final int selectedIndex;

  const _MatchTabs({required this.controller, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: .7,
            color: AppColors.white.withValues(alpha: 0.15),
          ),
        ),
      ),
      child: Row(
        children: [
          for (var index = 0; index < controller.tabs.length; index++)
            Expanded(
              child: InkWell(
                onTap: () {
                  controller.onTabTap(index);
                  if (index == 1) {
                    controller.lineUpCall(
                      id: controller.matchDetailModel?.data?.id?.toString(),
                    );
                  } else if (index == 2) {
                    controller.statisticCall(
                      id: controller.matchDetailModel?.data?.id?.toString(),
                    );
                  } else if (index == 3) {
                    controller.standingCall(
                      id: controller.matchDetailModel?.data?.id?.toString(),
                    );
                  } else {
                    controller.overViewCall(
                      id: controller.matchDetailModel?.data?.id?.toString(),
                    );
                  }
                },
                splashColor: AppColors.transparent,
                highlightColor: AppColors.transparent,
                child: SizedBox(
                  height: 25.h,
                  child: Column(
                    children: [
                      AppText(
                        text: controller.tabs[index],
                        color: selectedIndex == index
                            ? AppColors.white
                            : AppColors.grey929292,
                        fontWeight: FontWeight.w700,
                        textAlign: TextAlign.center,
                        fontFamily: AppStrings.fontFamilyManrope,
                      ),
                      const Spacer(),
                      Container(
                        height: 1.5.h,
                        color: selectedIndex == index
                            ? AppColors.amaranth
                            : AppColors.transparent,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SelectedTabBody extends GetView<MatchDetailController> {
  final int index;
  const _SelectedTabBody({required this.index});
  @override
  Widget build(BuildContext context) {
    switch (index) {
      case 1:
        return LineupWidget(controller: controller);
      case 2:
        return const StaticsWidget();
      case 3:
        return StandingsWidget(
          fixtureID: controller.matchDetailModel?.data?.id,
        );
      default:
        return const OverviewWidger();
    }
  }
}
