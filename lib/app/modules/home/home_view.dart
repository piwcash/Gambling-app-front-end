import 'package:sportbetting/app/modules/betting/betting_preview_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/comon_date_selector.dart';
import 'package:sportbetting/app/common_widget/home_header.dart';
import 'package:sportbetting/app/common_widget/live_match_shimmer.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';
import '../../common/storage/user_storage.dart';
import '../../common_widget/custom_cache_networking_image.dart';
import '../../common_widget/live_status_card.dart';
import '../match_detail/match_screen/match_detail_controller.dart';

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
            GetBuilder<MoreController>(
              builder: (moreController) {
                return HomeHeader(
                  userName: _homeUserName(moreController),
                  subtitle: AppStrings.greatSeeyouback,
                );
              },
            ),
            yHeight(15.h),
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
                    onPressed: () =>
                        Get.to(() => const BettingPreviewView(jackpot: false)),
                    icon: const Icon(Icons.people_outline),
                    label: const Text('Versus'),
                  ),
                ),
              ],
            ),
            yHeight(15.h),
            Obx(() => monthHeader(context, controller)),
            yHeight(12.h),
            Obx(() => dateRange(controller)),
            yHeight(20.h),
            GetBuilder<HomeController>(
              builder: (controller) {
                return Obx(
                  () =>
                      matchTabs(controller, controller.selectedMatchTab.value),
                );
              },
            ),
            yHeight(15.h),
            Obx(
              () => AppText(
                text: (controller.selectedMatchTab.value == 0)
                    ? AppStrings.liveMatch
                    : (controller.selectedMatchTab.value == 1)
                    ? AppStrings.upcoming
                    : AppStrings.completed,
                color: AppColors.grey929292,
                fontFamily: AppStrings.fontFamilyManrope,
                fontWeight: FontWeight.w500,
              ),
            ),
            yHeight(10.h),
            GetBuilder<HomeController>(
              builder: (controller) {
                return Obx(
                  () => MatchList(
                    matches: controller.selectedMatches,
                    isLoading: controller.isLoadSportFixture,
                    controller: controller,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

String _homeUserName(MoreController moreController) {
  final profileName = moreController.profileModel?.data?.fullName?.trim();
  if (profileName != null && profileName.isNotEmpty) return profileName;

  final storedName = Storage.getValue(Constants.userName)?.toString().trim();
  if (storedName != null && storedName.isNotEmpty) return storedName;
  return UserStorage.getUser()?.data?.fullName?.trim() ?? '';
}

Widget monthHeader(BuildContext context, HomeController controller) {
  final selectedDate = controller.selectedDate.value;

  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      AppText(
        text: '${_monthName(selectedDate.month)} ${selectedDate.year}',
        textSize: 20.spMin,
        color: AppColors.whiteFCFDFD,
        fontWeight: FontWeight.w700,
        fontFamily: AppStrings.fontFamilyManrope,
      ),
      const Spacer(),
      InkWell(
        onTap: () async {
          final pickedDate = await showDatePicker(
            context: context,
            initialDate: selectedDate,
            firstDate: DateTime(selectedDate.year - 5),
            lastDate: DateTime(selectedDate.year + 5),
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: const ColorScheme.light(
                    primary: AppColors.amaranth,
                    onPrimary: AppColors.white,
                    onSurface: AppColors.black,
                  ),
                  textButtonTheme: TextButtonThemeData(
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.amaranth,
                    ),
                  ),
                ),
                child: child!,
              );
            },
          );

          if (pickedDate != null) {
            controller.selectDate(pickedDate);
          }
        },
        borderRadius: BorderRadius.circular(20.r),
        child: Padding(
          padding: EdgeInsets.all(6.w),
          child: AppAssets.iconsCalendar.svg(width: 20.w),
        ),
      ),
    ],
  );
}

CommonDateSelector dateRange(HomeController controller) {
  final dates = _buildDateRange(controller.selectedDate.value);

  return CommonDateSelector(
    dates: dates,
    onDateTap: (date) => controller.selectDate(date.date),
  );
}

List<CommonDateItem> _buildDateRange(DateTime selectedDate) {
  final today = DateTime.now();
  final startDate = DateTime(today.year, today.month, today.day - 3);

  return List.generate(14, (index) {
    final date = DateTime(
      startDate.year,
      startDate.month,
      startDate.day + index,
    );
    return CommonDateItem(
      day: _weekdayName(date.weekday),
      number: date.day.toString().padLeft(2, '0'),
      date: date,
      selected: _isSameDate(date, selectedDate),
    );
  });
}

String _weekdayName(int weekday) {
  const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return weekdays[weekday - 1];
}

String _monthName(int month) {
  const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  return months[month - 1];
}

bool _isSameDate(DateTime first, DateTime second) {
  return first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;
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

class MatchList extends StatelessWidget {
  final List<HomeMatchModel> matches;
  final bool isLoading;
  final HomeController? controller;

  const MatchList({
    super.key,
    required this.matches,
    required this.isLoading,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return MatchListShimmer();
    }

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
          MatchCard(match: match, controller: controller ?? HomeController()),
          if (match != matches.last) yHeight(14.h),
        ],
      ],
    );
  }
}

class MatchCard extends StatelessWidget {
  final HomeMatchModel match;
  final HomeController controller;

  const MatchCard({super.key, required this.match, required this.controller});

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
        onTap: () =>
            Get.put(MatchDetailController()).matchDetails(id: match.id ?? ""),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: AppText(
                    text: match.league,
                    color: AppColors.grey929292,
                    fontWeight: FontWeight.w600,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                ),
                SizedBox(width: 8.w),
                (controller.selectedMatchTab.value == 0)
                    ? AppAssets.iconsLive.svg()
                    : (controller.selectedMatchTab.value == 1)
                    ? StatusBadge(text: "UPCOMING")
                    : StatusBadge(text: "COMPLETED"),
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
                _ScoreColumn(
                  match: match,
                  selectedDate: controller.selectedDate.value,
                ),
                _TeamColumn(
                  name: match.awayTeam,
                  logo: match.awayLogo,
                  alignment: CrossAxisAlignment.center,
                ),
              ],
            ),
            if (match.hasVoted && controller.selectedMatchTab.value != 2)
              _VoteSectionBar(
                homePercentage: match.homeVotePercent.toString(),
                awayPercentage: match.awayVotePercent.toString(),
                drawPercentage: "0",
              ),
            yHeight(5.h),
          ],
        ),
      ),
    );
  }
}

class _TeamColumn extends StatelessWidget {
  final String name;
  final String logo;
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
        CustomCacheNetworkImage(
          img: logo,
          width: 47.w,
          height: 47.w,
          shape: ImageShape.circle,
          fit: BoxFit.cover,
          backgroundColor: AppColors.black1C2024,
        ),
        yHeight(8.h),
        AppText(
          text: name.split(' ').first,
          fontWeight: FontWeight.w700,
          fontFamily: AppStrings.fontFamilyManrope,
          maxlines: 1,
        ),
      ],
    );
  }
}

class _VoteSectionBar extends StatelessWidget {
  final String homePercentage;
  final String awayPercentage;
  final String drawPercentage;

  const _VoteSectionBar({
    required this.homePercentage,
    required this.awayPercentage,
    required this.drawPercentage,
  });

  @override
  Widget build(BuildContext context) {
    final homePercentValue = _percentValue(homePercentage);
    final votedPercent = homePercentValue / 100;

    return Padding(
      padding: EdgeInsets.only(top: 14.h),
      child: Container(
        padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 7.h),
        decoration: BoxDecoration(
          color: AppColors.black1C2024,
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: 'You voted',
              textSize: 14.spMin,
              color: AppColors.grey929292,
              fontWeight: FontWeight.w500,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
            yHeight(5.h),
            Row(
              children: [
                AppText(
                  text: _percentLabel(homePercentage),
                  textSize: 14.spMin,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
                xWidth(10.w),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          Container(
                            height: 3.h,
                            decoration: BoxDecoration(
                              color: AppColors.black0D1114,
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                          ),
                          Container(
                            width: constraints.maxWidth * votedPercent,
                            height: 3.h,
                            decoration: BoxDecoration(
                              color: AppColors.amaranth,
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                xWidth(10.w),
                AppText(
                  text: _percentLabel(awayPercentage),
                  textSize: 14.spMin,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  double _percentValue(String value) {
    final parsed = double.tryParse(value.replaceAll('%', '').trim());
    return (parsed ?? 0).clamp(0, 100).toDouble();
  }

  String _percentLabel(String value) {
    final parsed = _percentValue(value);
    return '${parsed.round()}%';
  }
}

class _ScoreColumn extends StatelessWidget {
  final HomeMatchModel match;
  final DateTime selectedDate;

  const _ScoreColumn({required this.match, required this.selectedDate});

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
          text: _formatEasternTime(match.matchTime, selectedDate),
          color: AppColors.grey929292,
          textSize: 14.spMin,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      ],
    );
  }
}

String _formatEasternTime(String matchTime, DateTime selectedDate) {
  final timeParts = matchTime.split(':');
  if (timeParts.length != 2) return matchTime;

  final hour = int.tryParse(timeParts.first);
  final minute = int.tryParse(timeParts.last);
  if (hour == null || minute == null) return matchTime;

  final apiDateTime = DateTime.utc(
    selectedDate.year,
    selectedDate.month,
    selectedDate.day,
    hour,
    minute,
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

  return '$formattedHour:$formattedMinute $period';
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
