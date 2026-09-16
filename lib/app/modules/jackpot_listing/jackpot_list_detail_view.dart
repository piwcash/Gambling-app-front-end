import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/player_back_icon.dart';

class JackpotDetailsScreen extends StatelessWidget {
  const JackpotDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Replace these with your API response/model values
    const String jackpotAmount = "50,000";
    const String entries = "1,000 entry • Shared jackpot";

    const int homeScore = 2;
    const int awayScore = 2;

    const String homeTeam = "Home Team";

    const String player1 = "Player 1";
    const String goal1Minute = "25'";

    const String player2 = "Player 2";
    const String goal2Minute = "67'";

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        leading: const BackIconButton().paddingOnly(left: 20),
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: AppText(
                      text: "Jackpot Details",
                      color: Colors.white,
                      textSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AppText(
                    text: jackpotAmount,
                    color: Colors.red,
                    textSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ],
              ),

              yHeight(10),

              AppText(
                text: entries,
                color: const Color(0xFFB8BCC2),
                textSize: 13,
              ),

              const AppText(
                text:
                    "Predict the final score, every scorer, and every goal\n"
                    "time correctly.",
                color: Color(0xFF9EA3AA),
                textSize: 13,
                lineHeight: 1.45,
                fontWeight: FontWeight.w400,
              ),

              yHeight(24),

              // Success message
              _successCard(),

              yHeight(24),

              // Home Score
              _dataCard(
                icon: Icons.sports_soccer,
                title: "Home team final score",
                value: homeScore.toString(),
              ),

              yHeight(14),

              // Away Score
              _dataCard(
                icon: Icons.sports_soccer,
                title: "Away team final score",
                value: awayScore.toString(),
              ),

              yHeight(14),

              // Home Team
              _dataCard(
                icon: Icons.sports_soccer,
                title: "Home Team",
                value: homeTeam,
              ),

              yHeight(14),

              // Goal 1
              _goalCard(
                title: "Goal 1: Scorer",
                player: player1,
                minute: goal1Minute,
              ),

              yHeight(14),

              // Goal 2
              _goalCard(
                title: "Goal 2: Scorer",
                player: player2,
                minute: goal2Minute,
              ),

              yHeight(30),

              // Back Button
              CommonButton(
                title: "Back",
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // Success Card
  // ----------------------------------------------------------

  Widget _successCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF021C10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF075C2E), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF07351E),
            ),
            child: const Icon(
              Icons.emoji_events,
              color: Color(0xFF24D46B),
              size: 27,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: "Match Submission Received",
                  color: Colors.white,
                  textSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                yHeight(6),
                AppText(
                  text: "Your prediction has been submitted successfully.",
                  color: const Color(0xFFA5ACA9),
                  textSize: 14,
                  lineHeight: 1.3,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // Normal Data Card
  // ----------------------------------------------------------

  Widget _dataCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1217),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF1C242C), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),

              const SizedBox(width: 12),

              AppText(
                text: title,
                color: const Color(0xFFE4E6E8),
                textSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),

          yHeight(14),

          AppText(
            text: value,
            color: Colors.white,
            textSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // Goal Card
  // ----------------------------------------------------------

  Widget _goalCard({
    required String title,
    required String player,
    required String minute,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1217),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF1C242C), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.sports_soccer, color: Colors.white, size: 20),

              const SizedBox(width: 12),

              AppText(
                text: title,
                color: const Color(0xFFE4E6E8),
                textSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),

          yHeight(14),

          AppText(
            text: player,
            color: Colors.white,
            textSize: 15,
            fontWeight: FontWeight.w500,
          ),

          yHeight(12),

          const AppText(
            text: "Goal minute",
            color: Color(0xFF8F969D),
            textSize: 14,
            fontWeight: FontWeight.w400,
          ),

          yHeight(4),

          AppText(
            text: minute,
            color: Colors.white,
            textSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
