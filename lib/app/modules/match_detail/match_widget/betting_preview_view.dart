import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/versus_requests_view.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

/// Jackpot submission and versus request form.
class BettingPreviewView extends StatefulWidget {
  final bool jackpot;
  final String? fixtureId;
  final int? teamId;
  const BettingPreviewView({
    super.key,
    required this.jackpot,
    this.fixtureId,
    this.teamId,
  });

  @override
  State<BettingPreviewView> createState() => _BettingPreviewViewState();
}

class _BettingPreviewViewState extends State<BettingPreviewView> {
  final _form = GlobalKey<FormState>();
  final _fixture = TextEditingController();
  bool _selectedHome = true;
  TextEditingController? _invalidPlayer;
  bool _isSubmittingJackpot = false;
  final _home = TextEditingController();
  final _away = TextEditingController();
  final _phone = TextEditingController();
  final _stake = TextEditingController(text: '');
  final List<
    ({TextEditingController player, TextEditingController minute, bool home})
  >
  _goals = [];

  @override
  void initState() {
    super.initState();
    if (!widget.jackpot) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _showJackpotHelp();
    });

    if (Get.isRegistered<MatchDetailController>()) {
      _fixture.text =
          Get.find<MatchDetailController>().matchDetailModel?.data?.id
              ?.toString() ??
          '';
    }
    _home.text = '2';
    _away.text = '2';
    for (final sample in [
      (player: '10', minute: '23', home: true),
      (player: '10', minute: '45+2', home: true),
      (player: '22', minute: '70', home: false),
      (player: '22', minute: '', home: false),
    ]) {
      _goals.add((
        player: TextEditingController(),
        minute: TextEditingController(text: sample.minute),
        home: sample.home,
      ));
    }
  }

  Future<void> _showJackpotHelp() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.black0D1114,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'How Jackpot works',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        content: const SingleChildScrollView(
          child: Text(
            '1. Predict the final score for both teams in this match.\n\n'
            '2. For each predicted goal, select the scorer from that team’s player list. Switch between Home Team and Away Team to complete both sides.\n\n'
            '3. Enter the minute of every goal. You can use added time, such as 45+2. For a 0–0 prediction, no scorers are needed.\n\n'
            '4. Check your prediction, then tap Send Request to submit your jackpot entry.\n\n'
            'To win, the final score, every scorer, and every goal time must all be correct. This is a shared jackpot. Check the jackpot listing for the entry fee and prize pool.\n\n'
            'You can view your submitted prediction from Match Details → View Jackpot.',
            style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text(
              'Got it',
              style: TextStyle(color: AppColors.amaranth),
            ),
          ),
        ],
      ),
    );
  }

  void _syncGoals(String _) {
    final home = int.tryParse(_home.text);
    final away = int.tryParse(_away.text);
    if (home == null || away == null || home < 0 || away < 0) return;
    setState(() {
      for (final team in [true, false]) {
        final expected = team ? home : away;
        final existing = _goals.where((goal) => goal.home == team).toList();
        for (final goal in existing.skip(expected)) {
          _goals.remove(goal);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            goal.player.dispose();
            goal.minute.dispose();
          });
        }
        for (var i = existing.length; i < expected; i++) {
          _goals.add((
            player: TextEditingController(),
            minute: TextEditingController(),
            home: team,
          ));
        }
      }
    });
  }

  @override
  void dispose() {
    for (final controller in [_fixture, _home, _away, _phone, _stake]) {
      controller.dispose();
    }
    for (final goal in _goals) {
      goal.player.dispose();
      goal.minute.dispose();
    }
    super.dispose();
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    bool numeric = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        keyboardType: numeric ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white),
          floatingLabelStyle: const TextStyle(color: Colors.white),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 2),
          ),
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) return 'Required';
          if (numeric &&
              (int.tryParse(value) == null || int.parse(value) < 0)) {
            return 'Enter a valid whole number';
          }
          return null;
        },
      ),
    );
  }

  Map<int, String> _playersForTeam(bool home) {
    if (!Get.isRegistered<MatchDetailController>()) return {};
    final data = Get.find<MatchDetailController>().playerListingBetModel?.data;
    final players = <int, String>{};
    if (home) {
      for (final player in data?.homePlayers ?? []) {
        if (player.playerId != null) {
          players[player.playerId!] =
              player.name ?? 'Player ${player.playerId}';
        }
      }
    } else {
      for (final player in data?.awayPlayers ?? []) {
        if (player.playerId != null) {
          players[player.playerId!] =
              player.name ?? 'Player ${player.playerId}';
        }
      }
    }
    return players;
  }

  Widget _playerDropdown(int index) {
    final goal = _goals[index];
    final players = _playersForTeam(goal.home);
    final selected = int.tryParse(goal.player.text);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<int>(
        key: ValueKey(
          '${identityHashCode(goal.player)}:${players.keys.join(',')}:$selected',
        ),
        initialValue: players.containsKey(selected) ? selected : null,
        isExpanded: true,
        dropdownColor: AppColors.black0D1114,
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(
          labelText: 'Player',
          labelStyle: TextStyle(color: Colors.white),
          floatingLabelStyle: TextStyle(color: Colors.white),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 2),
          ),
          border: OutlineInputBorder(),
        ),
        hint: Text(
          players.isEmpty ? 'No players available' : 'Select player',
          style: const TextStyle(color: AppColors.grey929292),
        ),
        items: players.entries
            .map(
              (player) => DropdownMenuItem(
                value: player.key,
                child: Text(player.value, overflow: TextOverflow.ellipsis),
              ),
            )
            .toList(),
        onChanged: players.isEmpty
            ? null
            : (value) {
                setState(() => goal.player.text = value?.toString() ?? '');
              },
        validator: (value) => value == null || !players.containsKey(value)
            ? 'Select a player'
            : null,
      ),
    );
  }

  Map<String, dynamic> _predictionPayload() => {
    'fixture_id': int.parse(_fixture.text.trim()),
    'predicted_home_score': int.parse(_home.text.trim()),
    'predicted_away_score': int.parse(_away.text.trim()),
    'predicted_scorers': _goals
        .map(
          (goal) => {
            'player_id': int.parse(goal.player.text.trim()),
            'minute': goal.minute.text
                .trim()
                .split('+')
                .map(int.parse)
                .reduce((minute, addedTime) => minute + addedTime),
          },
        )
        .toList(),
  };

  Future<void> _review() async {
    if (_isSubmittingJackpot) return;
    if (!widget.jackpot && !_form.currentState!.validate()) return;
    if (widget.jackpot && (int.tryParse(_fixture.text.trim()) ?? 0) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid fixture ID.')),
      );
      return;
    }
    if (widget.jackpot) {
      for (final goal in _goals) {
        final players = _playersForTeam(goal.home);
        final playerId = int.tryParse(goal.player.text.trim());
        if (players.containsKey(playerId)) continue;
        final goalNumber =
            _goals
                .where((entry) => entry.home == goal.home)
                .toList()
                .indexOf(goal) +
            1;
        setState(() {
          _selectedHome = goal.home;
          _invalidPlayer = goal.player;
        });
        Get.snackbar(
          'Validation',
          playerId == null
              ? 'Select a player for ${goal.home ? "Home" : "Away"} Team, goal $goalNumber.'
              : 'The selected player for ${goal.home ? "Home" : "Away"} Team, goal $goalNumber is no longer in the squad. Please select again.',
          colorText: AppColors.white,
        );
        return;
      }
    }
    if (widget.jackpot && !_form.currentState!.validate()) return;
    if (widget.jackpot &&
        _goals.any(
          (goal) => !RegExp(
            r'^\d{1,3}(\+\d{1,2})?$',
          ).hasMatch(goal.minute.text.trim()),
        )) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: AppText(
            lineHeight: 1.4,
            text: 'Enter goal times as minutes, for example 23 or 45+2.',
            color: AppColors.black,
          ),
        ),
      );
      return;
    }
    if (widget.jackpot &&
        (int.parse(_home.text) != _goals.where((g) => g.home).length ||
            int.parse(_away.text) != _goals.where((g) => !g.home).length)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: AppText(
            color: AppColors.black,
            lineHeight: 1.4,
            text:
                'Add one scorer and goal time for every predicted goal, matching each team’s score.',
          ),
        ),
      );
      return;
    }
    if (!widget.jackpot &&
        (!RegExp(r'^\+?[0-9]{8,15}$').hasMatch(_phone.text.trim()) ||
            int.parse(_stake.text) <= 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: AppText(
            lineHeight: 1.4,
            color: AppColors.black,
            text: 'Enter a valid phone number and a stake greater than zero.',
          ),
        ),
      );
      return;
    }
    if (!widget.jackpot) {
      final fixtureId = widget.fixtureId;
      final teamId = widget.teamId;
      if ((int.tryParse(fixtureId ?? '') ?? 0) <= 0 ||
          teamId == null ||
          teamId <= 0) {
        Get.snackbar(
          'Error',
          'Please select a match and team first.',
          colorText: AppColors.white,
        );
        return;
      }
      final opponentPhone = _phone.text.trim();
      final success = await Get.find<MatchDetailController>().versusRequestCall(
        opponentPhone: opponentPhone,
        betAmount: int.parse(_stake.text.trim()),
        fixtureID: fixtureId!,
        teamId: teamId,
      );
      if (!mounted || !success) return;
      Get.toNamed(
        Routes.VERSUS_REQUEST_SUCCESS,
        arguments: {'opponentPhone': opponentPhone},
      );
      return;
    }
    final payload = _predictionPayload();
    _isSubmittingJackpot = true;
    try {
      await Get.find<MatchDetailController>().joinJackpotCall(
        fixtureId: payload['fixture_id'] as int,
        predictedHomeScore: payload['predicted_home_score'] as int,
        predictedAwayScore: payload['predicted_away_score'] as int,
        predictedScorers:
            payload['predicted_scorers'] as List<Map<String, dynamic>>,
      );
    } finally {
      _isSubmittingJackpot = false;
    }
  }

  Widget _predictionCard({required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF1C2024)),
      ),
      child: Material(type: MaterialType.transparency, child: child),
    );
  }

  Widget _predictionLabel(String label) => Row(
    children: [
      const Icon(
        Icons.sports_soccer_outlined,
        size: 15,
        color: AppColors.white,
      ),
      const SizedBox(width: 8),
      AppText(text: label, textSize: 14, fontWeight: FontWeight.w500),
    ],
  );

  Widget _scoreCard(
    String label,
    String hint,
    TextEditingController controller,
  ) {
    return _predictionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _predictionLabel(label),
          const SizedBox(height: 16),
          TextFormField(
            controller: controller,
            onChanged: _syncGoals,
            keyboardType: TextInputType.number,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: AppColors.grey929292,
                fontSize: 14,
              ),
              isDense: true,
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            validator: (value) {
              final score = int.tryParse(value ?? '');
              return score == null || score < 0
                  ? 'Enter a valid whole number'
                  : null;
            },
          ),
        ],
      ),
    );
  }

  Widget _jackpotBody() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(text: 'Jackpot', textSize: 18, fontWeight: FontWeight.w600),
            AppText(text: '50,000', textSize: 18, color: Color(0xFFFF0000)),
          ],
        ),
        const SizedBox(height: 8),
        const AppText(text: '1,000 entry • Shared jackpot', textSize: 14),
        const SizedBox(height: 6),
        const AppText(
          text:
              'Predict the final score, every scorer, and every goal time correctly.',
          textSize: 14,
          lineHeight: 1.35,
          color: AppColors.grey929292,
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF462020)),
            gradient: const LinearGradient(
              colors: [Color(0xFF1B0304), Color(0xFF070A0C)],
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(text: 'Match Selection Coming Soon', textSize: 12),
              SizedBox(height: 10),
              AppText(
                text:
                    'Sample prediction filled in for practice. You can edit every field.',
                textSize: 14,
                lineHeight: 1.35,
                color: AppColors.grey929292,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _scoreCard(
          'Home team final score',
          'Enter home team final score',
          _home,
        ),
        _scoreCard('Away team final score', 'Enter score', _away),
        for (var i = 0; i < _goals.length; i++) ...[
          if (i == 0)
            _predictionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _predictionLabel(_selectedHome ? 'Home Team' : 'Away Team'),
                  const SizedBox(height: 16),
                  DropdownButtonHideUnderline(
                    child: DropdownButton<bool>(
                      value: _selectedHome,
                      isExpanded: true,
                      isDense: true,
                      dropdownColor: AppColors.black0D1114,
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        size: 18,
                        color: AppColors.grey929292,
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: true,
                          child: AppText(
                            text: 'Home Team',
                            textSize: 14,
                            color: AppColors.grey929292,
                          ),
                        ),
                        DropdownMenuItem(
                          value: false,
                          child: AppText(
                            text: 'Away Team',
                            textSize: 14,
                            color: AppColors.grey929292,
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          _selectedHome = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          if (_goals[i].home == _selectedHome)
            _predictionCard(
              child: Theme(
                data: Theme.of(
                  context,
                ).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  key: ValueKey(
                    '${identityHashCode(_goals[i].player)}:${_invalidPlayer == _goals[i].player}',
                  ),
                  initiallyExpanded: _invalidPlayer == _goals[i].player,
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: const EdgeInsets.only(top: 16),
                  title: _predictionLabel('Goal ${i + 1}: Scorer'),
                  subtitle: const Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: AppText(
                      text: 'Player and goal minute',
                      textSize: 14,
                      color: AppColors.grey929292,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.keyboard_arrow_down,
                    size: 18,
                    color: AppColors.grey929292,
                  ),
                  children: [
                    _playerDropdown(i),
                    _field('Goal time (for example 45+2)', _goals[i].minute),
                  ],
                ),
              ),
            ),
        ],
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.backgroundColor,
        colorScheme: const ColorScheme.dark(primary: AppColors.amaranth),
      ),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: () => Navigator.of(context).maybePop(),
            icon: AppAssets.iconsBackIcon.svg(width: 20.w, height: 15.h),
          ),
          backgroundColor: AppColors.backgroundColor,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          actions: [
            if (widget.jackpot)
              IconButton(
                tooltip: 'How Jackpot works',
                onPressed: _showJackpotHelp,
                icon: const Icon(Icons.help_outline, color: Colors.white),
              ),
          ],
        ),
        body: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              children: [
                widget.jackpot
                    ? GetBuilder<MatchDetailController>(
                        builder: (_) => _jackpotBody(),
                      )
                    : Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text: widget.jackpot
                                      ? '50,000'
                                      : 'Challenge a Friend',
                                  textSize: 20,
                                ),
                                yHeight(10),
                                AppText(
                                  textSize: 15,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppStrings.fontFamilyManrope,
                                  lineHeight: 1.3,
                                  color: AppColors.grey929292,
                                  text: widget.jackpot
                                      ? '1,000 entry • Shared jackpot\nPredict the final score, every scorer and every goal time correctly.'
                                      : 'Find an opponent by phone number. Both players contribute an equal stake. The winner receives the whole pot; a draw means both players lose their stakes.',
                                ),
                              ],
                            ),
                            yHeight(18),
                            if (widget.jackpot) ...[
                              const ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: Icon(Icons.sports_soccer),
                                title: AppText(
                                  text: 'Match selection coming soon',
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppStrings.fontFamilyManrope,
                                  textSize: 15,
                                ),
                                subtitle: AppText(
                                  text:
                                      'Sample prediction filled in for practice. You can edit every field.',
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppStrings.fontFamilyManrope,
                                  lineHeight: 1.4,
                                  textSize: 15,
                                ),
                              ),
                              yHeight(15),
                              _field(
                                'Home team final score',
                                _home,
                                numeric: true,
                              ),
                              _field(
                                'Away team final score',
                                _away,
                                numeric: true,
                              ),
                              for (var i = 0; i < _goals.length; i++) ...[
                                Row(
                                  children: [
                                    Expanded(
                                      child: DropdownButton<bool>(
                                        value: _goals[i].home,
                                        items: const [
                                          DropdownMenuItem(
                                            value: true,
                                            child: AppText(text: 'Home team'),
                                          ),
                                          DropdownMenuItem(
                                            value: false,
                                            child: AppText(text: 'Away team'),
                                          ),
                                        ],
                                        onChanged: (value) => setState(() {
                                          final goal = _goals[i];
                                          _goals[i] = (
                                            player: goal.player,
                                            minute: goal.minute,
                                            home: value!,
                                          );
                                        }),
                                      ),
                                    ),
                                  ],
                                ),
                                _field(
                                  'Goal ${i + 1}: scorer',
                                  _goals[i].player,
                                ),
                                _field(
                                  'Goal time (for example 45+2)',
                                  _goals[i].minute,
                                ),
                              ],
                            ] else ...[
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: CustomTextField(
                                  controller: _phone,
                                  label: 'Opponent phone number',
                                  prefixIcon: const Icon(
                                    Icons.phone_outlined,
                                    size: 16,
                                  ),
                                  hintText:
                                      'Enter phone number with country code',
                                  keyboardType: TextInputType.phone,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Required';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: CustomTextField(
                                  controller: _stake,
                                  label: 'Bet Amount',
                                  hintText: 'Enter bet amount',
                                  prefixIcon: const Icon(
                                    Icons.payments_outlined,
                                    size: 16,
                                  ),
                                  keyboardType: TextInputType.number,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Required';
                                    }
                                    if (int.tryParse(value) == null ||
                                        int.parse(value) < 0) {
                                      return 'Enter a valid whole number';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              AppText(
                                lineHeight: 1.5,
                                textSize: 14,
                                color: AppColors.grey676D73,
                                text:
                                    '1. Send a request\n2. Opponent accepts and chooses a match\n3. Select teams and confirm equal stakes\n4. Follow the match and result',
                              ),
                            ],
                            if (widget.jackpot) ...[
                              yHeight(24),
                              CommonButton(
                                title: 'Review prediction',
                                onPressed: _review,
                              ),
                              yHeight(16),
                              AppText(
                                text:
                                    'Preview only. Betting is not available yet.',
                                textAlign: TextAlign.center,
                                textSize: 15,
                                fontFamily: AppStrings.fontFamilyManrope,
                                color: AppColors.grey676D73,
                              ),
                            ],
                          ],
                        ),
                      ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(15, 12, 15, 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CommonButton(
                          title: 'Send Request',
                          backgroundColor: const Color(0xFFE50914),
                          onPressed: _review,
                        ),
                        yHeight(12),
                        CommonButton(
                          title: 'View Request',
                          backgroundColor: widget.jackpot
                              ? AppColors.black1C2024
                              : AppColors.black0D1114,
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const VersusRequestsView(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
