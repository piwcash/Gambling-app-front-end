import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/player_listing_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

import '../../../common_widget/custome_loader.dart';

class VoteBestPlayerController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString selectedTeam = VotePlayerFilter.all.obs;
  final RxString searchQuery = ''.obs;
  final Rxn<VotePlayerModel> selectedPlayer = Rxn<VotePlayerModel>();
  final RxBool showNamePublicly = true.obs;
  final RxBool isVoteConfirmed = false.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  PlayerListModel? playerListModel;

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

  void onFilterTap(String filter) {
    selectedTeam.value = filter;
  }

  void onAllPlayersTap() => onFilterTap(VotePlayerFilter.all);
  void onHomeTeamTap() => onFilterTap(homeTeamName);
  void onAwayTeamTap() => onFilterTap(awayTeamName);
  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  void onPlayerTap(VotePlayerModel player) {
    selectedPlayer.value = player;
    isVoteConfirmed.value = false;
    showNamePublicly.value = true;
    Get.toNamed(Routes.SEE_VOTE_PLAYER);
  }

  void onSeeVoteConfirmTap() {
    Get.toNamed(Routes.VOTE_CONFIRM);
  }

  void onShowNamePubliclyChanged(bool value) {
    showNamePublicly.value = value;
  }

  void onConfirmVoteTap() {
    isVoteConfirmed.value = true;
    Get.offNamed(Routes.VOTE_SUCCESS);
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
  Future<void> playerListing({String? fixtureID, String? teamID}) async {
    if (fixtureID == null || fixtureID.trim().isEmpty) {
      return;
    }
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
}

abstract class VotePlayerFilter {
  static const String all = 'All Players';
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
