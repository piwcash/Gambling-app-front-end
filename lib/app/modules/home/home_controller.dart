import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/sport_fixture_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class HomeController extends GetxController {
  final RxInt selectedMatchTab = 0.obs;
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  int get liveCount => liveMatches.length;
  int get upcomingCount => upcomingMatches.length;
  int get completedCount => completedMatches.length;

  final ApiHelper _apiHelper = ApiHelper.to;
  String? uploadImag;
  SportFixturesModel? sportFixturesModel;
  SportFixturesModel? upcomingSportFixturesModel;
  SportFixturesModel? completedSportFixturesModel;
  bool isLoadSportFixture = false;

  @override
  void onInit() {
    super.onInit();
    fetchHomeFixtures();
  }

  void selectMatchTab(int index) {
    if (selectedMatchTab.value == index) return;
    selectedMatchTab.value = index;
    if (index == 1) {
      fetchUpcomingFixtures();
    } else if (index == 2) {
      fetchCompletedFixtures();
    }
  }

  void selectDate(DateTime date) {
    if (_isSameDate(selectedDate.value, date)) return;
    selectedDate.value = date;

    switch (selectedMatchTab.value) {
      case 1:
        fetchUpcomingFixtures();
        break;
      case 2:
        fetchCompletedFixtures();
        break;
      default:
        sportLeague();
    }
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

  List<HomeMatchModel> get liveMatches {
    final fixtures = sportFixturesModel?.data?.data ?? <Datas>[];
    return fixtures.map(_fixtureToMatch).toList();
  }

  List<HomeMatchModel> get upcomingMatches {
    final fixtures = upcomingSportFixturesModel?.data?.data ?? <Datas>[];
    return fixtures.map(_fixtureToMatch).toList();
  }

  List<HomeMatchModel> get completedMatches {
    final fixtures = completedSportFixturesModel?.data?.data ?? <Datas>[];
    return fixtures.map(_fixtureToMatch).toList();
  }

  // Fetch Sport Fixture Call
  Future<void> fetchHomeFixtures() async {
    isLoadSportFixture = true;
    update();
    try {
      final fixtures = await Future.wait([
        _fetchSportFixtures(),
        _fetchSportFixtures(status: 'upcoming'),
        _fetchSportFixtures(status: 'completed'),
      ]);

      sportFixturesModel = fixtures[0];
      upcomingSportFixturesModel = fixtures[1];
      completedSportFixturesModel = fixtures[2];
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLoadSportFixture = false;
      update();
    }
  }

  Future<void> sportLeague() async {
    isLoadSportFixture = true;
    update();
    try {
      sportFixturesModel = await _fetchSportFixtures();
      isLoadSportFixture = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLoadSportFixture = false;
      update();
    }
  }

  // Upcoming match
  Future<void> fetchUpcomingFixtures() async {
    isLoadSportFixture = true;
    update();
    try {
      upcomingSportFixturesModel = await _fetchSportFixtures(
        status: 'upcoming',
      );
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLoadSportFixture = false;
      update();
    }
  }

  // Completed match
  Future<void> fetchCompletedFixtures() async {
    isLoadSportFixture = true;
    update();
    try {
      completedSportFixturesModel = await _fetchSportFixtures(
        status: 'completed',
      );
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLoadSportFixture = false;
      update();
    }
  }

  Future<SportFixturesModel> _fetchSportFixtures({String? status}) async {
    final response = await _apiHelper.getApi(_sportFixturesUrl(status: status));
    ApiResponse.getResponse(response);
    return SportFixturesModel.fromJson(response.body);
  }

  String _sportFixturesUrl({String? status}) {
    if (status == null) return Constants.sportFixturesUrl;

    final params = <String, String>{
      'league_id': '12',
      'date': _selectedDateValue,
      'status': status,
    };

    return Uri(
      path: Constants.sportFixturesUrl,
      queryParameters: params,
    ).toString();
  }

  String get _selectedDateValue {
    final date = selectedDate.value;
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  bool _isSameDate(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  HomeMatchModel _fixtureToMatch(Datas fixture) {
    return HomeMatchModel(
      id: fixture.id.toString(),
      league: fixture.league?.name ?? 'Unknown league',
      homeTeam: fixture.homeTeam?.name ?? 'Home team',
      awayTeam: fixture.awayTeam?.name ?? 'Away team',
      homeScore: fixture.homeScore ?? 0,
      awayScore: fixture.awayScore ?? 0,
      matchTime: _formatMatchTime(fixture.startingAt),
      homeLogo: fixture.homeTeam?.imagePath ?? "",
      awayLogo: fixture.awayTeam?.imagePath ?? "",
      leagueImagePath: fixture.league?.imagePath,
    );
  }

  String _formatMatchTime(String? startingAt) {
    if (startingAt == null || startingAt.trim().isEmpty) return '--';

    final dateTime = DateTime.tryParse(startingAt);
    if (dateTime == null) return startingAt;

    final localDateTime = dateTime.toLocal();
    final hour = localDateTime.hour.toString().padLeft(2, '0');
    final minute = localDateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  // Match Details
  Future<void> matchDetails({String? id}) async {
    if (id == null || id.trim().isEmpty) return;

    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(
        '${Constants.fixtureDetailUrl}/$id',
      );
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.MATCH_DETAIL);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }
}

class HomeMatchModel {
  final String? id;
  final String league;
  final String homeTeam;
  final String awayTeam;
  final int homeScore;
  final int awayScore;
  final String matchTime;
  final int homeVotePercent;
  final int awayVotePercent;
  final String homeLogo;
  final String awayLogo;
  final String? leagueImagePath;
  final bool hasVoted;

  const HomeMatchModel({
    required this.id,
    required this.league,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.matchTime,
    required this.homeLogo,
    required this.awayLogo,
    this.leagueImagePath,
    this.homeVotePercent = 12,
    this.awayVotePercent = 50,
    this.hasVoted = true,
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
