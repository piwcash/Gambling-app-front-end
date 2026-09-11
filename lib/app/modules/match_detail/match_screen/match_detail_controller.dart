import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/odd_winning_percentage_model.dart';
import 'package:sportbetting/app/models/player_leader_board_model.dart';
import 'package:sportbetting/app/models/match_detail_model.dart';
import 'package:sportbetting/app/models/over_view_model.dart';
import 'package:sportbetting/app/models/player_lineup_model.dart';
import 'package:sportbetting/app/models/standing_model.dart';
import 'package:sportbetting/app/models/statistic_model.dart';
import 'package:sportbetting/app/models/team_leader_board_model.dart';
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
  PlayerLeaderBoardModel? playerLeaderBoardModel;
  TeamLeaderBoardModel? teamLeaderBoardModel;
  OddWinningPercentageModel? oddWinningPercentageModel;
  String? _leaderBoardMatchId;
  String _leaderBoardType = LeaderBoardType.player;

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

  // -------- Statistic Call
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
  Future<void> favoriteAdd({
    int? fixtureId,
    List<int> teamIds = const [],
  }) async {
    if (fixtureId == null || teamIds.isEmpty || isFavorite.value) return;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.favoriteAddUrl, {
        "fixture_id": fixtureId,
        "team_ids": teamIds,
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

  Future<void> removeFavourite({String? fixtureId, String? teamId}) async {
    if (fixtureId == null ||
        fixtureId.trim().isEmpty ||
        teamId == null ||
        teamId.trim().isEmpty) {
      return;
    }
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.removeFavouriteUrl, {
        "fixture_id": fixtureId,
      });
      ApiResponse.getResponse(response);
      isFavorite.value = false;
      matchDetailModel?.data?.isFavorite = 0;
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
  Future<void> leaderBoard({
    String? matchId,
    String type = LeaderBoardType.player,
  }) async {
    if (matchId == null || matchId.trim().isEmpty || type.trim().isEmpty) {
      return;
    }
    _leaderBoardMatchId = matchId;
    _leaderBoardType = type;
    CustomLoaders.showLoading();
    update();
    try {
      final url = Uri.parse(
        '${Constants.leaderboardUrl}/$matchId',
      ).replace(queryParameters: {'type': type}).toString();
      final response = await _apiHelper.getApi(url);
      ApiResponse.getResponse(response);
      _setLeaderBoardModel(response.body, type);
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

  Future<void> refreshLeaderBoard() async {
    final matchId =
        _leaderBoardMatchId ?? matchDetailModel?.data?.id?.toString();
    if (matchId == null || matchId.trim().isEmpty) return;

    try {
      final url = Uri.parse(
        '${Constants.leaderboardUrl}/$matchId',
      ).replace(queryParameters: {'type': _leaderBoardType}).toString();
      final response = await _apiHelper.getApi(url);
      ApiResponse.getResponse(response);
      _setLeaderBoardModel(response.body, _leaderBoardType);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      update();
    }
  }

  Future<void> loadTeamLeaderBoard({String? fixtureId}) async {
    final matchId =
        fixtureId ??
        _leaderBoardMatchId ??
        matchDetailModel?.data?.id?.toString();
    if (matchId == null || matchId.trim().isEmpty) return;

    _leaderBoardMatchId = matchId;
    _leaderBoardType = LeaderBoardType.team;
    await refreshLeaderBoard();
  }

  void _setLeaderBoardModel(Map<String, dynamic> body, String type) {
    if (type == LeaderBoardType.team) {
      teamLeaderBoardModel = TeamLeaderBoardModel.fromJson(body);
      return;
    }
    playerLeaderBoardModel = PlayerLeaderBoardModel.fromJson(body);
  }

  // Team Vote Call
  Future<void> teamVoteCall({
    String? fixtureId,
    String? teamId,
    String voteType = TeamVoteType.winner,
  }) async {
    if (fixtureId == null ||
        fixtureId.trim().isEmpty ||
        teamId == null ||
        teamId.trim().isEmpty ||
        voteType.trim().isEmpty) {
      return;
    }
    CustomLoaders.showLoading();
    update();
    try {
      final url = Uri.parse(Constants.teamVoteUrl)
          .replace(
            queryParameters: {
              "fixture_id": fixtureId,
              "team_id": teamId,
              "vote_type": voteType,
            },
          )
          .toString();
      final response = await _apiHelper.getApi(url);
      ApiResponse.getResponse(response);
      _leaderBoardMatchId = fixtureId;
      _leaderBoardType = LeaderBoardType.team;
      CustomLoaders.closeDialog();
      Get.offAllNamed(
        Routes.VOTE_SUCCESS,
        arguments: {'type': LeaderBoardType.team},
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

  //  Odd Winning Percentage Showing
  Future<void> oddWinningPercentageCall({required String? fixtureId}) async {
    CustomLoaders.showLoading();
    update();
    try {
      final url = Uri.parse(
        Constants.oddWinningPercentageUrl,
      ).replace(queryParameters: {'fixture_id': fixtureId}).toString();
      final response = await _apiHelper.getApi(url);
      ApiResponse.getResponse(response);
      oddWinningPercentageModel = OddWinningPercentageModel.fromJson(
        response.body,
      );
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

  // Versus Request
  Future<void> versusRequestCall({
    required String opponentPhone,
    required int betAmount,
  }) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.versusRequestUrl, {
        "opponent_phone": opponentPhone,
        "bet_amount": betAmount,
      });
      ApiResponse.getResponse(response);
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

  // Join Jackpot
  Future<void> joinJackpotCall({
    required int fixtureId,
    required int predictedHomeScore,
    required int predictedAwayScore,
    required List<Map<String, dynamic>> predictedScorers,
  }) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.joinJackpotUrl, {
        "fixture_id": fixtureId,
        "predicted_home_score": predictedHomeScore,
        "predicted_away_score": predictedAwayScore,
        "predicted_scorers": predictedScorers,
      });
      ApiResponse.getResponse(response);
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

  // Accetp or Decline request versus
  Future<void> accepOrDeclineCall({required int id}) async {
    CustomLoaders.showLoading();
    update();
    try {
      final url = Constants.respondToVersusUrl(id);
      final response = await _apiHelper.getApi(url);
      ApiResponse.getResponse(response);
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

  // Incoming versus

  Future<void> incomingVerseCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(
        Constants.incomingVerseRequestUrl,
      );
      ApiResponse.getResponse(response);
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
}

//  ---------- Model ------------------
abstract class TeamVoteType {
  static const String winner = 'best';
}

abstract class LeaderBoardType {
  static const String player = 'player';
  static const String team = 'team';
}
