import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/player_detail_model.dart';
import 'package:sportbetting/app/models/player_listing_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

import '../../../common_widget/custome_loader.dart';

class VoteBestPlayerController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString selectedTeam = VotePlayerFilter.all.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedVoteType = VotePlayerType.best.obs;
  final Rxn<VotePlayerModel> selectedPlayer = Rxn<VotePlayerModel>();
  final RxBool showNamePublicly = true.obs;
  final RxBool isVoteConfirmed = false.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  PlayerListModel? playerListModel;
  PlayerDetailModel? playerDetailModel;

  String get homeTeamName =>
      playerListModel?.data?.homeTeam?.name ?? 'Home Team';

  String get awayTeamName =>
      playerListModel?.data?.awayTeam?.name ?? 'Away Team';

  List<VotePlayerModel> get players {
    return (playerListModel?.data?.players ?? <Players>[]).map((item) {
      final rating = num.tryParse(item.rating?.toString() ?? '');
      return VotePlayerModel(
        id: item.playerId,
        name: item.player?.displayName ?? item.player?.name ?? 'Unknown player',
        teamId: item.teamId,
        team: item.team?.name ?? 'Unknown team',
        imagePath: item.player?.imagePath ?? '',
        jerseyNumber: item.jerseyNumber,
        votePercent: rating?.round() ?? 0,
      );
    }).toList();
  }

  List<VotePlayerModel> get filteredPlayers {
    final team = selectedTeam.value;
    final query = searchQuery.value.trim().toLowerCase();

    return players.where((player) {
      final matchesTeam = team == VotePlayerFilter.all || player.team == team;
      final matchesSearch =
          query.isEmpty ||
          player.name.toLowerCase().contains(query) ||
          player.team.toLowerCase().contains(query);

      return matchesTeam && matchesSearch;
    }).toList();
  }

  String get confirmPlayerName =>
      selectedPlayer.value?.displayName ?? 'Rasmus Hojlund';

  String get selectedVoteLabel {
    return selectedVoteType.value == VotePlayerType.worst
        ? 'Worst Player'
        : 'Best Player';
  }

  String get voteScreenTitle => 'Vote for $selectedVoteLabel';

  void onFilterTap(String filter) {
    selectedTeam.value = filter;
  }

  void onAllPlayersTap() => onFilterTap(VotePlayerFilter.all);
  void onHomeTeamTap() => onFilterTap(homeTeamName);
  void onAwayTeamTap() => onFilterTap(awayTeamName);
  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  Future<void> onPlayerTap(VotePlayerModel player) async {
    selectedPlayer.value = player;
    isVoteConfirmed.value = false;
    showNamePublicly.value = true;
    await playerDetail(
      fixtureID: playerListModel?.data?.fixtureId?.toString(),
      playerID: player.id?.toString(),
      type: selectedVoteType.value,
    );
  }

  void onSeeVoteConfirmTap() {
    Get.toNamed(Routes.VOTE_CONFIRM);
  }

  void onShowNamePubliclyChanged(bool value) {
    showNamePublicly.value = value;
  }

  Future<void> onConfirmVoteTap() async {
    await playerVoteCall(
      fixtureID:
          playerDetailModel?.data?.fixtureId ??
          playerListModel?.data?.fixtureId?.toString(),
      teamID:
          playerDetailModel?.data?.team?.id?.toString() ??
          selectedPlayer.value?.teamId?.toString(),
      playerID:
          playerDetailModel?.data?.player?.id?.toString() ??
          selectedPlayer.value?.id?.toString(),
      type: playerDetailModel?.data?.voteType ?? selectedVoteType.value,
    );
  }

  void onCancelVoteTap() {
    Get.back();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // Player listing call Call
  Future<void> playerListing({
    String? fixtureID,
    String? teamID,
    String type = VotePlayerType.best,
  }) async {
    if (fixtureID == null || fixtureID.trim().isEmpty) {
      return;
    }
    selectedVoteType.value = type;
    selectedTeam.value = VotePlayerFilter.all;
    searchQuery.value = '';
    searchController.clear();
    selectedPlayer.value = null;
    playerDetailModel = null;
    CustomLoaders.showLoading();
    update();
    try {
      final url = Uri.parse(Constants.playerListUrl)
          .replace(
            queryParameters: {'fixture_id': fixtureID, 'team_id': teamID},
          )
          .toString();
      final response = await _apiHelper.getApi(url);
      ApiResponse.getResponse(response);
      playerListModel = PlayerListModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.VOTE_BEST_PLAYER);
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

  // Player Details Call
  Future<void> playerDetail({
    String? fixtureID,
    String? playerID,
    String? type,
  }) async {
    if (fixtureID == null ||
        fixtureID.trim().isEmpty ||
        playerID == null ||
        playerID.trim().isEmpty ||
        type == null ||
        type.trim().isEmpty) {
      return;
    }
    CustomLoaders.showLoading();
    update();
    try {
      final url = Uri.parse(Constants.playerDetailUrl)
          .replace(
            queryParameters: {
              'fixture_id': fixtureID,
              'player_id': playerID,
              'vote_type': type,
            },
          )
          .toString();
      final response = await _apiHelper.getApi(url);
      ApiResponse.getResponse(response);
      playerDetailModel = PlayerDetailModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.SEE_VOTE_PLAYER);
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

  // Player Vote Call
  Future<void> playerVoteCall({
    String? fixtureID,
    String? teamID,
    String? playerID,
    String? type,
  }) async {
    if (fixtureID == null ||
        fixtureID.trim().isEmpty ||
        teamID == null ||
        teamID.trim().isEmpty ||
        playerID == null ||
        playerID.trim().isEmpty ||
        type == null ||
        type.trim().isEmpty) {
      return;
    }
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.votePlayerUrl, {
        "fixture_id": fixtureID,
        "team_id": teamID,
        "player_id": playerID,
        "vote_type": type,
      });
      ApiResponse.getResponse(response);
      isVoteConfirmed.value = true;
      CustomLoaders.closeDialog();
      Get.offNamed(Routes.VOTE_SUCCESS);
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

abstract class VotePlayerFilter {
  static const String all = 'All Players';
}

abstract class VotePlayerType {
  static const String best = 'best';
  static const String worst = 'worst';
}

class VotePlayerModel {
  final int? id;
  final String name;
  final int? teamId;
  final String team;
  final String imagePath;
  final int? jerseyNumber;
  final int votePercent;

  const VotePlayerModel({
    this.id,
    required this.name,
    this.teamId,
    required this.team,
    this.imagePath = '',
    this.jerseyNumber,
    required this.votePercent,
  });

  String get displayName => name;
}
