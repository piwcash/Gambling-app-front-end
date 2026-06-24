import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/leader_board_model.dart';
import 'package:sportbetting/app/models/match_detail_model.dart';
import 'package:sportbetting/app/models/over_view_model.dart';
import 'package:sportbetting/app/models/player_lineup_model.dart';
import 'package:sportbetting/app/models/standing_model.dart';
import 'package:sportbetting/app/models/statistic_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

enum MatchTimeStatus { upcoming, live, completed, unknown }

class MatchDetailController extends GetxController {
  static const Duration _liveMatchDuration = Duration(hours: 3);

  final RxInt selectedTabIndex = 0.obs;
  final RxBool isFavorite = false.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  MatchDetailModel? matchDetailModel;
  PlayerLineUpModel? playerLineUpModel;
  StandingModel? standingModel;
  StatisticModel? statisticModel;
  OverviewModel? overviewModel;
  final RxBool isLeaderBoard = false.obs;
  LeaderBoardModel? leaderBoardModel;

  bool isTabSelected(int index) => selectedTabIndex.value == index;
  bool isLineUp = false;
  bool isStanding = false;
  bool isStatistic = false;
  bool isOverview = false;

  MatchTimeStatus get matchTimeStatus {
    final startingAt = matchDetailModel?.data?.startingAt;
    if (startingAt == null || startingAt.trim().isEmpty) {
      return MatchTimeStatus.unknown;
    }

    final startTime = DateTime.tryParse(startingAt)?.toLocal();
    if (startTime == null) return MatchTimeStatus.unknown;

    final now = DateTime.now();
    if (now.isBefore(startTime)) return MatchTimeStatus.upcoming;
    if (now.isBefore(startTime.add(_liveMatchDuration))) {
      return MatchTimeStatus.live;
    }
    return MatchTimeStatus.completed;
  }

  final List<String> tabs = const [
    'Overview',
    'Lineups',
    'Statistics',
    'Standings',
  ];

  void onTabTap(int index) {
    if (index < 0 || index >= tabs.length) return;
    selectedTabIndex.value = index;
  }

  // Match Details
  Future<void> matchDetails({String? id}) async {
    if (id == null || id.trim().isEmpty) return;
    selectedTabIndex.value = 0;
    isFavorite.value = false;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(
        '${Constants.fixtureDetailUrl}/$id',
      );
      ApiResponse.getResponse(response);
      matchDetailModel = MatchDetailModel.fromJson(response.body);
      isFavorite.value = matchDetailModel?.data?.isFavorite == 1;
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

  // over view Call
  Future<void> overViewCall({String? id}) async {
    isOverview = true;
    update();
    try {
      final response = await _apiHelper.getApi('${Constants.overViewUrl}/$id');
      ApiResponse.getResponse(response);
      overviewModel = OverviewModel.fromJson(response.body);
      isOverview = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isOverview = false;
      update();
    }
  }

  // Player LineUp
  Future<void> lineUpCall({String? id}) async {
    isLineUp = true;
    update();
    try {
      final response = await _apiHelper.getApi('${Constants.lineUpUrl}/$id');
      ApiResponse.getResponse(response);
      playerLineUpModel = PlayerLineUpModel.fromJson(response.body);
      isLineUp = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLineUp = false;
      update();
    }
  }

  // Standing Call
  Future<void> standingCall({String? id}) async {
    isStanding = true;
    update();
    try {
      final response = await _apiHelper.getApi('${Constants.standingUrl}/$id');
      ApiResponse.getResponse(response);
      standingModel = StandingModel.fromJson(response.body);
      isStanding = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isStanding = false;
      update();
    }
  }

  // Statistic Call
  Future<void> statisticCall({String? id}) async {
    isStatistic = true;
    update();
    try {
      final response = await _apiHelper.getApi('${Constants.statisticUrl}/$id');
      ApiResponse.getResponse(response);
      statisticModel = StatisticModel.fromJson(response.body);
      isStatistic = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isStatistic = false;
      update();
    }
  }

  // Favorites Add Call
  Future<void> favoriteAdd({String? teamId}) async {
    if (teamId == null || teamId.trim().isEmpty || isFavorite.value) return;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.favoriteAddUrl, {
        "team_id": teamId,
      });
      ApiResponse.getResponse(response);
      isFavorite.value = true;
      matchDetailModel?.data?.isFavorite = 1;
      CustomLoaders.closeDialog();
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

  // Leader Board Call
  Future<void> leaderBoard({String? matchId}) async {
    if (matchId == null || matchId.trim().isEmpty) return;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.favoriteAddUrl, {
        "team_id": matchId,
      });
      ApiResponse.getResponse(response);
      leaderBoardModel = LeaderBoardModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.LEADERBOARD);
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
