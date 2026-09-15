import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

import '../match_screen/match_detail_controller.dart';

/// Request details UI. Returns the selected response to the caller.
class VersusDetailView extends StatefulWidget {
  const VersusDetailView({
    super.key,
    this.opponentName = 'Leslie Alexander',
    this.betAmount = 25,
    this.profilePhoto,
  });

  final String opponentName;
  final int? betAmount;
  final String? profilePhoto;

  @override
  State<VersusDetailView> createState() => _VersusDetailViewState();
}

class _VersusDetailViewState extends State<VersusDetailView> {
  int _selectedTeam = 0;
  static const _red = Color(0xFFE50914);
  bool _submitting = false;

  Future<void> _chooseTeam() async {
    if (_submitting) return;
    final arguments = Get.arguments;
    final requestId = arguments is Map
        ? int.tryParse(arguments['requestId']?.toString() ?? '')
        : null;
    final controller = Get.find<MatchDetailController>();
    final match = controller.matchDetailModel?.data;
    // The accepted response's fixture_id is passed as teamId by this flow.
    final teamId = arguments is Map && arguments.containsKey('teamId')
        ? int.tryParse(arguments['teamId']?.toString() ?? '')
        : (_selectedTeam == 0 ? match?.homeTeamId : match?.awayTeamId);
    if (requestId == null || requestId <= 0 || teamId == null || teamId <= 0) {
      Get.snackbar(
        'Error',
        'Request or team details are unavailable.',
        colorText: AppColors.white,
      );
      return;
    }
    _submitting = true;
    try {
      Get.toNamed(Routes.BETTING_MATCH_CONFIRM);
      // await controller.chooseTeamCall(id: requestId, teamId: teamId);
    } finally {
      _submitting = false;
    }
  }

  Widget _team(int index, String name, String subtitle, String imageUrl) {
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
              SizedBox(
                width: 40,
                height: 40,
                child: imageUrl.trim().isEmpty
                    ? const Icon(
                        Icons.shield_outlined,
                        color: AppColors.grey929292,
                      )
                    : Image.network(
                        imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => const Icon(
                          Icons.shield_outlined,
                          color: AppColors.grey929292,
                        ),
                      ),
              ),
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
                      text: subtitle,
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
    final fixture =
        Get.find<MatchDetailController>().versusMatchDeatilModel?.data?.fixture;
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
            Center(
              child: CircleAvatar(
                radius: 38,
                backgroundImage: const AssetImage(AppAssets.imagesUserPhoto),
                foregroundImage: widget.profilePhoto?.isNotEmpty == true
                    ? NetworkImage(widget.profilePhoto!)
                    : null,
                onForegroundImageError: widget.profilePhoto?.isNotEmpty == true
                    ? (_, _) {}
                    : null,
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
                          text: '${widget.betAmount ?? '—'} Token',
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
              fixture?.homeTeam?.name ?? 'Home Team',
              fixture?.homeTeam?.shortCode ?? '',
              fixture?.homeTeam?.imagePath ?? '',
            ),
            _team(
              1,
              fixture?.awayTeam?.name ?? 'Away Team',
              fixture?.awayTeam?.shortCode ?? '',
              fixture?.awayTeam?.imagePath ?? '',
            ),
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
                title: 'View ',
                backgroundColor: _red,
                height: 48,
                onPressed: _chooseTeam,
              ),
              const SizedBox(height: 12),
              CommonButton(
                title: 'Back',
                backgroundColor: const Color(0xFF1C2024),
                height: 48,
                onPressed: () => Get.toNamed(Routes.BETTING_MATCH_CONFIRM),
                // Navigator.of(context).pop({'status': 'Declined'}),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
