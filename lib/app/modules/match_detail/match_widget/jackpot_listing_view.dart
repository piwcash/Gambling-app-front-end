import 'package:flutter/material.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';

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
      backgroundColor: const Color(0xFF02070D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF02070D),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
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
                    child: Text(
                      "Jackpot Details",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    jackpotAmount,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Text(
                entries,
                style: const TextStyle(color: Color(0xFFB8BCC2), fontSize: 13),
              ),

              const Text(
                "Predict the final score, every scorer, and every goal\n"
                "time correctly.",
                style: TextStyle(
                  color: Color(0xFF9EA3AA),
                  fontSize: 13,
                  height: 1.45,
                ),
              ),

              const SizedBox(height: 24),

              // Success message
              _successCard(),

              const SizedBox(height: 24),

              // Home Score
              _dataCard(
                icon: Icons.sports_soccer,
                title: "Home team final score",
                value: homeScore.toString(),
              ),

              const SizedBox(height: 14),

              // Away Score
              _dataCard(
                icon: Icons.sports_soccer,
                title: "Away team final score",
                value: awayScore.toString(),
              ),

              const SizedBox(height: 14),

              // Home Team
              _dataCard(
                icon: Icons.sports_soccer,
                title: "Home Team",
                value: homeTeam,
              ),

              const SizedBox(height: 14),

              // Goal 1
              _goalCard(
                title: "Goal 1: Scorer",
                player: player1,
                minute: goal1Minute,
              ),

              const SizedBox(height: 14),

              // Goal 2
              _goalCard(
                title: "Goal 2: Scorer",
                player: player2,
                minute: goal2Minute,
              ),

              const SizedBox(height: 30),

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

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Match Submission Received",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Your prediction has been submitted successfully.",
                  style: TextStyle(
                    color: Color(0xFFA5ACA9),
                    fontSize: 14,
                    height: 1.3,
                  ),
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

              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFFE4E6E8),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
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

              Text(
                title,
                style: const TextStyle(color: Color(0xFFE4E6E8), fontSize: 16),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            player,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            "Goal minute",
            style: TextStyle(color: Color(0xFF8F969D), fontSize: 14),
          ),

          const SizedBox(height: 4),

          Text(
            minute,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
