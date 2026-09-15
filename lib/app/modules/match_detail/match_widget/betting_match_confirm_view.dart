import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/util/exports.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import '../match_screen/match_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

/// Match confirmation using the loaded versus match details.
class BettingMatchConfirmView extends StatelessWidget {
  const BettingMatchConfirmView({super.key});

  Widget _player(String name, String? image, int? betAmount) {
    final photo = image?.trim() ?? '';
    final photoUrl = photo.startsWith('https://') || photo.startsWith('http://')
        ? photo
        : '${Constants.profilePhotoPathUrl}$photo';
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: const AssetImage(AppAssets.imagesUserPhoto),
            foregroundImage: photo.isEmpty ? null : NetworkImage(photoUrl),
            onForegroundImageError: photo.isEmpty ? null : (_, _) {},
          ),
          const SizedBox(height: 9),
          AppText(
            text: name,
            textSize: 16,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 4),
          AppText(
            text: '${betAmount ?? '—'} Token',
            textSize: 12,
            fontWeight: FontWeight.w600,
            color: const Color(0xFFFFD14A),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MatchDetailController>(
      builder: (controller) {
        final data = controller.versusMatchDeatilModel?.data;
        final fixture = data?.fixture;
        final start = DateTime.tryParse(fixture?.startingAt ?? '');
        final startLabel = start == null
            ? 'Time unavailable'
            : DateFormat('dd MMM yyyy, hh:mm a').format(start.toLocal());
        final venue = [fixture?.venueName, fixture?.venueCityName]
            .whereType<String>()
            .where((value) => value.trim().isNotEmpty)
            .join(', ');
        final totalPot =
            data?.totalPot ??
            (data?.betAmount == null ? null : data!.betAmount! * 2);
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          body: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 310,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(AppAssets.imagesClubBg, fit: BoxFit.cover),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0, .55, 1],
                          colors: [
                            Colors.transparent,
                            Colors.transparent,
                            AppColors.backgroundColor,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SafeArea(
                child: Column(
                  children: [
                    SizedBox(
                      height: 56,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: IconButton(
                              tooltip: MaterialLocalizations.of(
                                context,
                              ).backButtonTooltip,
                              onPressed: () => Navigator.of(context).maybePop(),
                              icon: AppAssets.iconsBackIcon.svg(
                                width: 20,
                                height: 15,
                              ),
                            ),
                          ),
                          const AppText(
                            text: 'Match Confirmed',
                            textSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        children: [
                          SizedBox(height: 100.h),

                          AppText(
                            text:
                                '${fixture?.homeTeam?.name ?? 'Home Team'} vs ${fixture?.awayTeam?.name ?? 'Away Team'}',
                            textSize: 24,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 3),
                          AppText(
                            text:
                                '$startLabel\n${venue.isEmpty ? 'Venue unavailable' : venue}',
                            textSize: 16,
                            lineHeight: 1.8,
                            color: AppColors.grey929292,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 50),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 15,
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.black0D1114,
                              borderRadius: BorderRadius.circular(9),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: .08),
                              ),
                            ),
                            child: Row(
                              children: [
                                _player(
                                  data?.challenger?.fullName ??
                                      'Unknown player',
                                  data?.challenger?.profilePhoto,
                                  data?.betAmount,
                                ),
                                Container(
                                  width: 1,
                                  height: 60,
                                  color: Colors.white.withValues(alpha: .08),
                                ),
                                _player(
                                  data?.opponent?.fullName ?? 'Unknown player',
                                  data?.opponent?.profilePhoto,
                                  data?.betAmount,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 30),
                          Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF250707), Color(0xFF090C0E)],
                              ),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFF51241F),
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  right: -16,
                                  top: 5,
                                  child: Opacity(
                                    opacity: .15,
                                    child: AppAssets.iconsCoilSc.svg(
                                      width: 140,
                                      height: 120,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          AppAssets.iconsCoilSc.svg(
                                            width: 48,
                                            height: 48,
                                          ),
                                          const SizedBox(width: 12),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              AppText(
                                                text: 'Total Pot',
                                                textSize: 16,
                                                color: AppColors.grey929292,
                                              ),
                                              const SizedBox(height: 3),
                                              AppText(
                                                text:
                                                    '${totalPot ?? '—'} Token',
                                                textSize: 24,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 14),
                                      Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 9,
                                          horizontal: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(
                                            alpha: .04,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ),
                                        ),
                                        child: const Text.rich(
                                          TextSpan(
                                            children: [
                                              TextSpan(
                                                text:
                                                    'Your bet is in progress ',
                                              ),
                                              TextSpan(
                                                text: 'Good luck!',
                                                style: TextStyle(
                                                  color: Color(0xFFFFD14A),
                                                ),
                                              ),
                                            ],
                                          ),
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),

                    CommonButton(
                      title: "Home Screen",
                      onPressed: () => Get.offAllNamed(Routes.DASHBOARD),
                    ).paddingSymmetric(horizontal: 15),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
