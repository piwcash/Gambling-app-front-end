import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class VoteBestPlayerController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString selectedTeam = VotePlayerFilter.all.obs;
  final RxString searchQuery = ''.obs;
  final Rxn<VotePlayerModel> selectedPlayer = Rxn<VotePlayerModel>();
  final RxBool showNamePublicly = true.obs;
  final RxBool isVoteConfirmed = false.obs;

  final List<VotePlayerModel> players = const [
    VotePlayerModel(name: 'R. Holjund', team: 'Man United', votePercent: 38),
    VotePlayerModel(
      name: 'Bruno Fernandes',
      team: 'Man United',
      votePercent: 28,
    ),
    VotePlayerModel(name: 'A. Garnacho', team: 'Man United', votePercent: 12),
    VotePlayerModel(name: 'Casemiro', team: 'Arsenal', votePercent: 6),
    VotePlayerModel(name: 'M. Rashford', team: 'Arsenal', votePercent: 5),
    VotePlayerModel(name: 'B. Saka', team: 'Arsenal', votePercent: 2),
  ];

  List<VotePlayerModel> get filteredPlayers {
    final team = selectedTeam.value;
    final query = searchQuery.value.trim().toLowerCase();

    return players.where((player) {
      final matchesTeam =
          team == VotePlayerFilter.all ||
          player.team == VotePlayerFilter.teamValue(team);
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
  void onManUnitedTap() => onFilterTap(VotePlayerFilter.manUnited);
  void onArsenalTap() => onFilterTap(VotePlayerFilter.arsenal);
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
}

abstract class VotePlayerFilter {
  static const String all = 'All Players';
  static const String manUnited = 'Men United';
  static const String arsenal = 'Arsenal';

  static String teamValue(String filter) {
    switch (filter) {
      case manUnited:
        return 'Man United';
      case arsenal:
        return 'Arsenal';
      default:
        return '';
    }
  }
}

class VotePlayerModel {
  final String name;
  final String team;
  final int votePercent;

  const VotePlayerModel({
    required this.name,
    required this.team,
    required this.votePercent,
  });

  String get displayName {
    switch (name) {
      case 'R. Holjund':
        return 'Rasmus Hojlund';
      case 'B. Saka':
        return 'Bukayo Saka';
      case 'M. Rashford':
        return 'Marcus Rashford';
      default:
        return name;
    }
  }
}
