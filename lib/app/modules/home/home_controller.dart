import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/notes_model.dart';
import 'package:sportbetting/app/models/sport_fixture_model.dart';
import 'package:sportbetting/app/models/wallet_transaction_model.dart'
    as wallet_transaction;
import 'package:sportbetting/app/routes/app_pages.dart';

import '../../common_widget/custome_loader.dart';

class HomeController extends GetxController {
  static const Duration _liveMatchDuration = Duration(hours: 3);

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
  wallet_transaction.WalletTransactonModel? walletTransactonModel;
  NoteListModel? noteListModel;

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
    update();
  }

  void selectDate(DateTime date) {
    if (_isSameDate(selectedDate.value, date)) return;
    selectedDate.value = date;
    fetchHomeFixtures();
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
    final errors = await Future.wait([
      _loadFixtureBucket(
        fetch: _fetchSportFixtures,
        assign: (model) => sportFixturesModel = model,
      ),
      _loadFixtureBucket(
        fetch: () => _fetchSportFixtures(status: 'upcoming'),
        assign: (model) => upcomingSportFixturesModel = model,
      ),
      _loadFixtureBucket(
        fetch: () => _fetchSportFixtures(status: 'completed'),
        assign: (model) => completedSportFixturesModel = model,
      ),
    ]);
    final failedRequests = errors.whereType<ApiError>().toList();
    if (failedRequests.length == errors.length) {
      _showApiError(failedRequests.first);
    }
    isLoadSportFixture = false;
    update();
  }

  Future<void> sportLeague() async {
    isLoadSportFixture = true;
    update();
    try {
      sportFixturesModel = await _fetchSportFixtures();
      isLoadSportFixture = false;
      update();
    } on ApiError catch (e) {
      _showApiError(e);
    } catch (e) {
      _showApiError(e);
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
      _showApiError(e);
    } catch (e) {
      _showApiError(e);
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
      _showApiError(e);
    } catch (e) {
      _showApiError(e);
    } finally {
      isLoadSportFixture = false;
      update();
    }
  }

  Future<SportFixturesModel> _fetchSportFixtures({String? status}) async {
    final response = await _apiHelper.getApi(_sportFixturesUrl(status: status));
    ApiResponse.getResponse(response);
    final model = SportFixturesModel.fromJson(response.body);

    if (status == null) {
      final fixtures = model.data?.data ?? <Datas>[];
      model.data?.data = fixtures.where(_isLiveFixture).toList();
    }

    return model;
  }

  Future<ApiError?> _loadFixtureBucket({
    required Future<SportFixturesModel> Function() fetch,
    required void Function(SportFixturesModel model) assign,
  }) async {
    try {
      assign(await fetch());
      return null;
    } on ApiError catch (e) {
      return e;
    } catch (e) {
      return ApiError(error: e.toString());
    }
  }

  void _showApiError(Object error) {
    final message = error is ApiError ? error.message : error.toString();
    Get.snackbar(
      "Error",
      message.trim().isEmpty
          ? 'Please check your internet connection'
          : message,
      colorText: AppColors.white,
    );
  }

  String _sportFixturesUrl({String? status}) {
    final params = <String, String>{'date': _selectedDateValue};
    if (status != null) params['status'] = status;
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

  // Football Is Live streaming or not checking

  bool _isLiveFixture(Datas fixture) {
    final startingAt = fixture.startingAt;
    if (startingAt == null || startingAt.trim().isEmpty) return false;
    final startTime = DateTime.tryParse(startingAt)?.toLocal();
    if (startTime == null) return false;
    final now = DateTime.now();
    final endTime = startTime.add(_liveMatchDuration);
    return !now.isBefore(startTime) && now.isBefore(endTime);
  }

  HomeMatchModel _fixtureToMatch(Datas fixture) {
    final prediction = fixture.prediction;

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
      homeVotePercent: _roundPercent(prediction?.homeProbability),
      awayVotePercent: _roundPercent(prediction?.awayProbability),
      hasVoted: prediction != null,
    );
  }

  int _roundPercent(double? value) {
    if (value == null) return 0;
    return value.clamp(0, 100).round();
  }

  String _formatMatchTime(String? startingAt) {
    if (startingAt == null || startingAt.trim().isEmpty) return '--';

    final dateTime = DateTime.tryParse(startingAt);
    if (dateTime == null) return startingAt;

    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  final noteTitleController = TextEditingController();
  final noteReminderController = TextEditingController();
  final noteDescriptionController = TextEditingController();
  bool _isAddingNote = false;

  void clearNoteFields() {
    noteTitleController.clear();
    noteReminderController.clear();
    noteDescriptionController.clear();
  }

  @override
  void onClose() {
    noteTitleController.dispose();
    noteReminderController.dispose();
    noteDescriptionController.dispose();
    super.onClose();
  }

  // Agent section add notes functionality
  Future<bool> addNotes({DateTime? reminderAt}) async {
    if (_isAddingNote) return false;
    if (noteTitleController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter a title', colorText: AppColors.white);
      return false;
    }
    _isAddingNote = true;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.addNotesUrl, {
        "title": noteTitleController.text.trim(),
        "reminder_at": reminderAt == null
            ? ''
            : DateFormat(
                "yyyy-MM-dd'T'HH:mm:ss'+00:00'",
              ).format(reminderAt.toUtc()),
        "description": noteDescriptionController.text.trim(),
      });
      ApiResponse.getResponse(response);
      return true;
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      _isAddingNote = false;
      update();
    }
    return false;
  }

  // Fetch notes listing
  Future<bool> fetchNotes() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(Constants.addNotesUrl);
      ApiResponse.getResponse(response);
      noteListModel = NoteListModel.fromJson(response.body);
      return true;
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      _isAddingNote = false;
      update();
    }
    return false;
  }

  // Delete Notes
  Future<void> deleteNotes(String? id) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.deleteApi(
        '${Constants.addNotesUrl}/$id',
      );
      ApiResponse.getResponse(response);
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

  // Wallet transaction API
  Future<void> fetchTransaction({bool openWallet = true}) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(Constants.transactionUrl);
      ApiResponse.getResponse(response);
      walletTransactonModel = wallet_transaction.WalletTransactonModel.fromJson(
        response.body,
      );
      CustomLoaders.closeDialog();
      if (openWallet) {
        Get.toNamed(Routes.WALLET);
      }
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

  Future<void> withdrawalCall({String? amount}) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.withdrawalUrl, {
        "amount": amount,
      });
      final data = ApiResponse.getResponse(response) ?? response.body;
      final receipt = data is Map ? data['data'] : null;
      CustomLoaders.closeDialog();
      Get.toNamed(
        Routes.WITHDRAWALSUCCESS,
        arguments: receipt is Map ? receipt : null,
      );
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
    this.homeVotePercent = 0,
    this.awayVotePercent = 0,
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
