import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_action_button.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

import '../../../common_widget/custom_player_paint.dart';

class LineupWidget extends StatefulWidget {
  final List<LineupTeam> teams;
  final ValueChanged<LineupPlayer>? onBestPlayerTap;
  final ValueChanged<LineupPlayer>? onWorstPlayerTap;

  const LineupWidget({
    super.key,
    this.teams = defaultLineupTeams,
    this.onBestPlayerTap,
    this.onWorstPlayerTap,
  });

  @override
  State<LineupWidget> createState() => _LineupWidgetState();
}

class _LineupWidgetState extends State<LineupWidget> {
  int _selectedTeamIndex = 0;

  LineupTeam get _selectedTeam => widget.teams[_selectedTeamIndex];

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

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 13.w),
      child: Column(
        children: [
          _TeamSelector(
            teams: widget.teams,
            selectedIndex: _selectedTeamIndex,
            onChanged: (index) => setState(() => _selectedTeamIndex = index),
          ),
          yHeight(11.h),
          AppText(
            text: 'FORMATION ${_selectedTeam.formation}',
            color: AppColors.grey929292,
            fontWeight: FontWeight.w700,
            textAlign: TextAlign.center,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
          yHeight(12.h),
          _LineupField(players: _selectedTeam.players),
          yHeight(13.h),
          _ActionButtons(
            bestPlayer: _selectedTeam.bestPlayer,
            worstPlayer: _selectedTeam.worstPlayer,
            onBestPlayerTap: widget.onBestPlayerTap,
            onWorstPlayerTap: widget.onWorstPlayerTap,
          ),
        ],
      ),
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
            Expanded(
              child: InkWell(
                onTap: () => onChanged(index),
                borderRadius: BorderRadius.circular(8.r),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selectedIndex == index
                        ? AppColors.amaranth
                        : AppColors.transparent,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: selectedIndex == index
                          ? AppColors.amaranth
                          : AppColors.white.withValues(alpha: 0.14),
                    ),
                  ),
                  child: AppText(
                    text: teams[index].name,
                    color: selectedIndex == index
                        ? AppColors.white
                        : AppColors.grey929292,
                    fontWeight: FontWeight.w700,
                    textAlign: TextAlign.center,
                    fontFamily: AppStrings.fontFamilyManrope,
                    maxlines: 1,
                  ),
                ),
              ),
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

class _ActionButtons extends StatelessWidget {
  final LineupPlayer? bestPlayer;
  final LineupPlayer? worstPlayer;
  final ValueChanged<LineupPlayer>? onBestPlayerTap;
  final ValueChanged<LineupPlayer>? onWorstPlayerTap;

  const _ActionButtons({
    required this.bestPlayer,
    required this.worstPlayer,
    required this.onBestPlayerTap,
    required this.onWorstPlayerTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: bestPlayer == null
                ? null
                : () => onBestPlayerTap?.call(bestPlayer!),
            borderRadius: BorderRadius.circular(12.r),
            child: ActionButton(
              title: 'Vote Best Player',
              backgroundColor: AppColors.amaranth,
              borderColor: AppColors.amaranth,
              textColor: AppColors.white,
            ),
          ),
        ),
        xWidth(12.w),
        Expanded(
          child: InkWell(
            onTap: worstPlayer == null
                ? null
                : () => onWorstPlayerTap?.call(worstPlayer!),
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
