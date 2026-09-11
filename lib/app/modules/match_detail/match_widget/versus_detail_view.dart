import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

import '../../../routes/app_pages.dart';

/// Request details UI. Returns the selected response to the caller.
class VersusDetailView extends StatefulWidget {
  const VersusDetailView({
    super.key,
    this.opponentName = 'Leslie Alexander',
    this.betAmount = 25,
  });

  final String opponentName;
  final int betAmount;

  @override
  State<VersusDetailView> createState() => _VersusDetailViewState();
}

class _VersusDetailViewState extends State<VersusDetailView> {
  int _selectedTeam = 0;
  static const _red = Color(0xFFE50914);

  Widget _team(int index, String name, String league, String asset) {
    final selected = _selectedTeam == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => setState(() => _selectedTeam = index),
        borderRadius: BorderRadius.circular(9),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.black0D1114,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected ? _red : Colors.white.withValues(alpha: .06),
            ),
          ),
          child: Row(
            children: [
              Image.asset(asset, width: 40, height: 40, fit: BoxFit.contain),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: name,
                      textSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 3),
                    AppText(
                      text: league,
                      textSize: 12,
                      color: AppColors.grey929292,
                    ),
                  ],
                ),
              ),
              if (selected)
                const CircleAvatar(
                  radius: 14,
                  backgroundColor: _red,
                  child: Icon(Icons.check, color: Colors.white, size: 17),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: () => Navigator.of(context).maybePop(),
          icon: AppAssets.iconsBackIcon.svg(width: 20, height: 15),
        ),
        title: const AppText(
          text: 'Requests Details',
          textSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(15, 25, 15, 20),
          children: [
            const Center(
              child: CircleAvatar(
                radius: 38,
                backgroundImage: AssetImage(AppAssets.imagesUserPhoto),
              ),
            ),
            const SizedBox(height: 13),
            AppText(
              text: widget.opponentName,
              textAlign: TextAlign.center,
              textSize: 24,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 2),
            AppText(
              text: 'has send you a versus request',
              textAlign: TextAlign.center,
              textSize: 16,
              color: AppColors.grey929292,
            ),
            const SizedBox(height: 26),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF200707), Color(0xFF080A0C)],
                ),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white.withValues(alpha: .10)),
              ),
              child: Row(
                children: [
                  AppAssets.iconsCoilSc.svg(width: 50, height: 50),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: 'Bet Amount (Each)',
                          textSize: 14,
                          color: AppColors.grey929292,
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          text: '${widget.betAmount} Token',
                          textSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _team(
              0,
              'Manchester City',
              'Premier League',
              'assets/images/manchester_team.png',
            ),
            _team(1, 'Arsenal', 'La Liga', 'assets/images/fc_bayern_team.png'),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15, 12, 15, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonButton(
                title: 'Accept',
                backgroundColor: _red,
                height: 48,
                onPressed: () => Get.toNamed(Routes.BETTING_MATCH_CONFIRM),
              ),
              const SizedBox(height: 12),
              CommonButton(
                title: 'Reject',
                backgroundColor: const Color(0xFF1C2024),
                height: 48,
                onPressed: () =>
                    Navigator.of(context).pop({'status': 'Declined'}),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
