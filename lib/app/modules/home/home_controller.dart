import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class HomeController extends GetxController {
  final RxInt selectedMatchTab = 0.obs;

  final List<HomeMatchModel> liveMatches = const [
    HomeMatchModel(
      league: 'Premier League',
      homeTeam: 'Man United',
      awayTeam: 'Arsenal',
      homeScore: 1,
      awayScore: 0,
      matchTime: '68.24',
      homeVotePercent: 62,
      awayVotePercent: 38,
      homeLogo: TeamLogoType.manchester,
      awayLogo: TeamLogoType.arsenal,
      hasVoted: true,
    ),
    HomeMatchModel(
      league: 'Premier League',
      homeTeam: 'Real Madrid',
      awayTeam: 'FC Bayern',
      homeScore: 1,
      awayScore: 3,
      matchTime: '68-24',
      homeLogo: TeamLogoType.realMadrid,
      awayLogo: TeamLogoType.bayern,
    ),
  ];

  final List<HomeMatchModel> upcomingMatches = const [];
  final List<HomeMatchModel> completedMatches = const [];

  void selectMatchTab(int index) {
    if (selectedMatchTab.value == index) return;
    selectedMatchTab.value = index;
  }

  List<HomeMatchModel> get selectedMatches {
    switch (selectedMatchTab.value) {
      case 1:
        return upcomingMatches;
      case 2:
        return completedMatches;
      default:
        return liveMatches;
    }
  }

  int get liveCount => liveMatches.length;
  int get upcomingCount => upcomingMatches.length;
  int get completedCount => completedMatches.length;
}

enum TeamLogoType { manchester, arsenal, realMadrid, bayern }

class HomeMatchModel {
  final String league;
  final String homeTeam;
  final String awayTeam;
  final int homeScore;
  final int awayScore;
  final String matchTime;
  final int homeVotePercent;
  final int awayVotePercent;
  final TeamLogoType homeLogo;
  final TeamLogoType awayLogo;
  final bool hasVoted;

  const HomeMatchModel({
    required this.league,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.matchTime,
    required this.homeLogo,
    required this.awayLogo,
    this.homeVotePercent = 0,
    this.awayVotePercent = 0,
    this.hasVoted = false,
  });
}

List<TransactionItemData> transactions = [
  TransactionItemData(
    icon: AppAssets.iconsBitWon,
    iconColor: AppColors.green00C951,
    title: 'Bet Won',
    date: 'May 15, 2026 - 10:30 AM',
    amount: '+1,253 TK',
    amountColor: AppColors.green00C951,
  ),
  TransactionItemData(
    icon: AppAssets.iconsBitLoss,
    iconColor: AppColors.redFF2C32,
    title: 'Bet Won',
    date: 'May 15, 2026 - 10:30 AM',
    amount: '+1,000 TK',
    amountColor: AppColors.redFF2C32,
  ),
  TransactionItemData(
    icon: AppAssets.iconsBitAdd,
    iconColor: AppColors.green00C951,
    title: 'Tokens Purchased',
    date: 'May 15, 2026 - 10:30 AM',
    amount: '+2,000 TK',
    amountColor: AppColors.green00C951,
  ),
];

class TransactionItemData {
  final String icon;
  final Color iconColor;
  final String title;
  final String date;
  final String amount;
  final Color amountColor;

  TransactionItemData({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.date,
    required this.amount,
    required this.amountColor,
  });
}
