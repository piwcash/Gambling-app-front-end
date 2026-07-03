import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_action_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/models/player_lineup_model.dart' as lineup;
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';

import '../../../common_widget/common_lineup_btn.dart';
import '../../../common_widget/custom_player_paint.dart';
import '../../../common_widget/line_up_shimmer.dart';
import '../../vote_best_player/vote_screen/vote_best_player_controller.dart';

class LineupWidget extends StatefulWidget {
  final MatchDetailController? controller;
  final List<LineupTeam> teams;
  final ValueChanged<LineupPlayer>? onBestPlayerTap;
  final ValueChanged<LineupPlayer>? onWorstPlayerTap;

  const LineupWidget({
    super.key,
    this.teams = defaultLineupTeams,
    this.controller,
    this.onBestPlayerTap,
    this.onWorstPlayerTap,
  });

  @override
  State<LineupWidget> createState() => _LineupWidgetState();
}

class _LineupWidgetState extends State<LineupWidget> {
  int _selectedTeamIndex = 0;

  @override
  void didUpdateWidget(covariant LineupWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_selectedTeamIndex >= widget.teams.length) {
      _selectedTeamIndex = widget.teams.isEmpty ? 0 : widget.teams.length - 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.teams.isEmpty) return const SizedBox.shrink();

    return GetBuilder<MatchDetailController>(
      builder: (controller) {
        if (controller.isLineUp) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 13.w),
            child: LineupShimmer(),
          );
        }

        final teams = _lineupTeamsFromController(controller);
        if (teams.isEmpty) return const _EmptyLineup();

        final selectedIndex = _selectedTeamIndex.clamp(0, teams.length - 1);
        final selectedTeam = teams[selectedIndex];
        if (selectedTeam.players.isEmpty) return _EmptyLineup();

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 13.w),
          child: Column(
            children: [
              _TeamSelector(
                teams: teams,
                selectedIndex: selectedIndex,
                onChanged: (index) =>
                    setState(() => _selectedTeamIndex = index),
              ),
              yHeight(11.h),
              AppText(
                text: 'FORMATION ${selectedTeam.formation}',
                color: AppColors.grey929292,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              yHeight(12.h),
              _LineupField(players: selectedTeam.players),
              yHeight(15.h),
              actionButtons(
                fixtureID:
                    controller.playerLineUpModel?.data?.first.fixtureId ?? 0,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EmptyLineup extends StatelessWidget {
  const _EmptyLineup();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(7.r),
      child: AspectRatio(
        aspectRatio: 0.72,
        child: Stack(
          children: [
            Positioned.fill(
              child: AppAssets.imagesFootballfield.png(fit: BoxFit.cover),
            ),
            const Positioned.fill(child: PitchLineWidget()),
            Center(
              child: AppText(
                text: "Player lineup is empty",
                color: AppColors.white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    ).paddingAll(14);
  }
}

List<LineupTeam> _lineupTeamsFromController(MatchDetailController controller) {
  final lineupData = controller.playerLineUpModel?.data ?? [];
  if (lineupData.isEmpty) {
    return <LineupTeam>[];
  }

  final starters = lineupData.where((player) => player.lineupType == 11);
  final groupedPlayers = <int, List<lineup.Data>>{};

  for (final player in starters) {
    final teamId = player.teamId;
    if (teamId == null) continue;
    groupedPlayers.putIfAbsent(teamId, () => []).add(player);
  }

  if (groupedPlayers.isEmpty) {
    return <LineupTeam>[];
  }

  final homeTeamId = controller.matchDetailModel?.data?.homeTeamId;
  final awayTeamId = controller.matchDetailModel?.data?.awayTeamId;
  final orderedTeamIds = <int>[
    if (homeTeamId != null && groupedPlayers.containsKey(homeTeamId))
      homeTeamId,
    if (awayTeamId != null && groupedPlayers.containsKey(awayTeamId))
      awayTeamId,
    ...groupedPlayers.keys.where(
      (teamId) => teamId != homeTeamId && teamId != awayTeamId,
    ),
  ];

  return orderedTeamIds.map((teamId) {
    final players = groupedPlayers[teamId]!;
    final isAwayTeam = awayTeamId != null && teamId == awayTeamId;
    return LineupTeam(
      name: players.first.team?.name ?? 'Team',
      formation: _formationFromPlayers(players),
      players: _playersFromApi(players, reverse: isAwayTeam),
    );
  }).toList();
}

List<LineupPlayer> _playersFromApi(
  List<lineup.Data> apiPlayers, {
  bool reverse = false,
}) {
  final rows = <int, List<MapEntry<lineup.Data, _FormationField>>>{};

  for (final player in apiPlayers) {
    final field = _formationFieldFromStats(player.stats);
    if (field.row == 0) continue;
    rows.putIfAbsent(field.row, () => []).add(MapEntry(player, field));
  }

  for (final rowPlayers in rows.values) {
    rowPlayers.sort((a, b) => a.value.column.compareTo(b.value.column));
  }

  final players = <LineupPlayer>[];

  for (final row in rows.keys.toList()..sort()) {
    final rowPlayers = rows[row]!;
    for (var index = 0; index < rowPlayers.length; index++) {
      final player = rowPlayers[index].key;
      final x = _pitchX(index: index, rowCount: rowPlayers.length);
      final y = _pitchY(row);
      players.add(
        LineupPlayer(
          name: player.player?.displayName ?? player.player?.name ?? 'Player',
          number: player.jerseyNumber ?? 0,
          x: reverse ? 1 - x : x,
          y: reverse ? 1 - y : y,
        ),
      );
    }
  }

  return players;
}

String _formationFromPlayers(List<lineup.Data> players) {
  final rowCounts = <int, int>{};

  for (final player in players) {
    final field = _formationFieldFromStats(player.stats);
    if (field.row <= 1) continue;
    rowCounts[field.row] = (rowCounts[field.row] ?? 0) + 1;
  }

  if (rowCounts.isEmpty) return '-';

  final rows = rowCounts.keys.toList()..sort();
  return rows.map((row) => rowCounts[row].toString()).join('-');
}

_FormationField _formationFieldFromStats(dynamic stats) {
  if (stats is! String || stats.trim().isEmpty) {
    return const _FormationField(row: 0, column: 0);
  }

  try {
    final decoded = jsonDecode(stats);
    if (decoded is Map<String, dynamic>) {
      return _FormationField.fromValue(decoded['formation_field']);
    }
  } catch (_) {
    final match = RegExp(
      r'"formation_field"\s*:\s*"(\d+):(\d+)"',
    ).firstMatch(stats);
    if (match != null) {
      return _FormationField(
        row: int.tryParse(match.group(1) ?? '') ?? 0,
        column: int.tryParse(match.group(2) ?? '') ?? 0,
      );
    }
  }

  return const _FormationField(row: 0, column: 0);
}

double _pitchX({required int index, required int rowCount}) {
  const slots = {
    1: [0.50],
    2: [0.26, 0.74],
    3: [0.13, 0.51, 0.88],
    4: [0.10, 0.36, 0.64, 0.90],
    5: [0.08, 0.29, 0.50, 0.71, 0.92],
  };

  final rowSlots = slots[rowCount];
  if (rowSlots != null && index < rowSlots.length) {
    return rowSlots[index];
  }

  return (index + 1) / (rowCount + 1);
}

double _pitchY(int row) {
  const rows = {1: 0.10, 2: 0.28, 3: 0.46, 4: 0.66, 5: 0.82};

  return rows[row] ?? 0.82;
}

class _FormationField {
  final int row;
  final int column;

  const _FormationField({required this.row, required this.column});

  factory _FormationField.fromValue(dynamic value) {
    final parts = value?.toString().split(':') ?? const [];
    if (parts.length != 2) {
      return const _FormationField(row: 0, column: 0);
    }

    return _FormationField(
      row: int.tryParse(parts.first) ?? 0,
      column: int.tryParse(parts.last) ?? 0,
    );
  }
}

class LineupTeam {
  final String name;
  final String formation;
  final List<LineupPlayer> players;

  const LineupTeam({
    required this.name,
    required this.formation,
    required this.players,
  });

  LineupPlayer? get bestPlayer => players.isEmpty ? null : players.first;
  LineupPlayer? get worstPlayer => players.isEmpty ? null : players.last;
}

class LineupPlayer {
  final String name;
  final int number;
  final double x;
  final double y;

  const LineupPlayer({
    required this.name,
    required this.number,
    required this.x,
    required this.y,
  });
}

class _TeamSelector extends StatelessWidget {
  final List<LineupTeam> teams;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  const _TeamSelector({
    required this.teams,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: Row(
        children: [
          for (var index = 0; index < teams.length; index++) ...[
            buildTabItem(
              index: index,
              selectedIndex: selectedIndex,
              title: teams[index].name,
              onChanged: onChanged,
            ),
            if (index != teams.length - 1) xWidth(12.w),
          ],
        ],
      ),
    );
  }
}

class _LineupField extends StatelessWidget {
  final List<LineupPlayer> players;

  const _LineupField({required this.players});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(7.r),
      child: AspectRatio(
        aspectRatio: 0.72,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Positioned.fill(
                  child: AppAssets.imagesFootballfield.png(fit: BoxFit.cover),
                ),
                const Positioned.fill(child: PitchLineWidget()),
                for (final player in players)
                  Positioned(
                    left: ((constraints.maxWidth * player.x) - 38.w)
                        .clamp(0, constraints.maxWidth - 76.w)
                        .toDouble(),
                    top: ((constraints.maxHeight * player.y) - 17.h)
                        .clamp(0, constraints.maxHeight - 44.h)
                        .toDouble(),
                    width: 76.w,
                    child: _PlayerMarker(player: player),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PlayerMarker extends StatelessWidget {
  final LineupPlayer player;

  const _PlayerMarker({required this.player});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 26.w,
          height: 26.w,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
          ),
          child: AppText(
            text: player.number.toString(),
            color: AppColors.black,
            textSize: 14.spMin,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
            fontFamily: AppStrings.fontFamilyManrope,
            maxlines: 1,
          ),
        ),
        yHeight(4.h),
        AppText(
          text: player.name,
          color: AppColors.white,
          textSize: 13.spMin,
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
          fontFamily: AppStrings.fontFamilyManrope,
          maxlines: 1,
          maxLength: 12,
        ),
      ],
    );
  }
}

Row actionButtons({int? fixtureID, int? teamID}) {
  final matchController = Get.find<MatchDetailController>();
  final isMatchCompleted =
      matchController.matchTimeStatus == MatchTimeStatus.completed;
  return Row(
    children: [
      Expanded(
        child: InkWell(
          onTap: () async {
            if (isMatchCompleted) {
              await matchController.leaderBoard(matchId: fixtureID?.toString());
              return;
            }
            final controller = Get.isRegistered<VoteBestPlayerController>()
                ? Get.find<VoteBestPlayerController>()
                : Get.put(VoteBestPlayerController());
            await controller.playerListing(
              fixtureID: fixtureID?.toString(),
              teamID: "",
              type: VotePlayerType.best,
            );
          },
          borderRadius: BorderRadius.circular(12.r),
          child: ActionButton(
            title: isMatchCompleted
                ? 'View Player Leaderboard'
                : 'Vote Best Player',
            backgroundColor: AppColors.amaranth,
            borderColor: AppColors.amaranth,
            textColor: AppColors.white,
          ),
        ),
      ),
      if (!isMatchCompleted) xWidth(12.w),
      if (!isMatchCompleted)
        Expanded(
          child: InkWell(
            onTap: () async {
              final controller = Get.isRegistered<VoteBestPlayerController>()
                  ? Get.find<VoteBestPlayerController>()
                  : Get.put(VoteBestPlayerController());
              await controller.playerListing(
                fixtureID: fixtureID?.toString(),
                teamID: "",
                type: VotePlayerType.worst,
              );
            },
            borderRadius: BorderRadius.circular(12.r),
            child: ActionButton(
              title: 'Vote Worst Player',
              backgroundColor: AppColors.transparent,
              borderColor: AppColors.amaranth,
              textColor: AppColors.redFF2C32,
            ),
          ),
        ),
    ],
  );
}

const List<LineupTeam> defaultLineupTeams = [
  LineupTeam(
    name: 'Man United',
    formation: '4-2-3-1',
    players: [
      LineupPlayer(name: 'A. Onana', number: 24, x: 0.50, y: 0.10),
      LineupPlayer(name: 'D. Dalot', number: 20, x: 0.10, y: 0.28),
      LineupPlayer(name: 'R. Varane', number: 19, x: 0.36, y: 0.30),
      LineupPlayer(name: 'L. Martinez', number: 6, x: 0.64, y: 0.30),
      LineupPlayer(name: 'L. Shaw', number: 23, x: 0.90, y: 0.28),
      LineupPlayer(name: 'Casemiro', number: 18, x: 0.26, y: 0.46),
      LineupPlayer(name: 'K. Rianfored', number: 37, x: 0.74, y: 0.46),
      LineupPlayer(name: 'A Garnacho', number: 17, x: 0.13, y: 0.66),
      LineupPlayer(name: 'B. Fernandes', number: 8, x: 0.51, y: 0.65),
      LineupPlayer(name: 'K. Mainoo', number: 10, x: 0.88, y: 0.66),
      LineupPlayer(name: 'R. Hejlwood', number: 8, x: 0.50, y: 0.82),
    ],
  ),
  LineupTeam(
    name: 'Arsenal',
    formation: '4-3-3',
    players: [
      LineupPlayer(name: 'D. Raya', number: 22, x: 0.50, y: 0.10),
      LineupPlayer(name: 'B. White', number: 4, x: 0.10, y: 0.28),
      LineupPlayer(name: 'W. Saliba', number: 2, x: 0.35, y: 0.28),
      LineupPlayer(name: 'G. Magalhaes', number: 6, x: 0.63, y: 0.28),
      LineupPlayer(name: 'O. Zinchenko', number: 35, x: 0.90, y: 0.28),
      LineupPlayer(name: 'D. Rice', number: 41, x: 0.25, y: 0.49),
      LineupPlayer(name: 'M. Odegaard', number: 8, x: 0.50, y: 0.45),
      LineupPlayer(name: 'K. Havertz', number: 29, x: 0.75, y: 0.49),
      LineupPlayer(name: 'G. Martinelli', number: 11, x: 0.15, y: 0.70),
      LineupPlayer(name: 'G. Jesus', number: 9, x: 0.50, y: 0.77),
      LineupPlayer(name: 'B. Saka', number: 7, x: 0.85, y: 0.70),
    ],
  ),
];
