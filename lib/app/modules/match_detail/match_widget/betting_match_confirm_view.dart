import 'package:flutter/material.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

/// Match confirmation layout with preview values until match data is supplied.
class BettingMatchConfirmView extends StatelessWidget {
  const BettingMatchConfirmView({super.key});

  Widget _player(String name, String image) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(radius: 24, backgroundImage: AssetImage(image)),
          const SizedBox(height: 9),
          AppText(
            text: name,
            textSize: 16,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 4),
          AppText(
            text: '25 Token',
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
                      const SizedBox(height: 82),
                      Center(
                        child: Image.asset(
                          AppAssets.imagesManchesterTeam,
                          width: 88,
                          height: 88,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const AppText(
                        text: 'Manchester City',
                        textSize: 24,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 3),
                      AppText(
                        text:
                            'Premier League\n07 May 2026, 08:30 PM\nOld Trafford, Manchester',
                        textSize: 16,
                        lineHeight: 1.8,
                        color: AppColors.grey929292,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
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
                              'Leslie Alexander',
                              AppAssets.imagesUserPhoto,
                            ),
                            Container(
                              width: 1,
                              height: 60,
                              color: Colors.white.withValues(alpha: .08),
                            ),
                            _player(
                              'Darlene Robertson',
                              AppAssets.imagesPlayerPhoto,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF250707), Color(0xFF090C0E)],
                          ),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFF51241F)),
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
                                          const AppText(
                                            text: '50 Token',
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
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: const Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Your bet is in progress ',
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
