import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/versus_requests_view.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

/// Local forms only. Submission awaits the betting API integration.
class BettingPreviewView extends StatefulWidget {
  final bool jackpot;
  const BettingPreviewView({super.key, required this.jackpot});

  @override
  State<BettingPreviewView> createState() => _BettingPreviewViewState();
}

class _BettingPreviewViewState extends State<BettingPreviewView> {
  final _form = GlobalKey<FormState>();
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

    _home.text = '1';
    _away.text = '2';
    _goals.addAll([
      (
        player: TextEditingController(text: 'John'),
        minute: TextEditingController(text: '20'),
        home: true,
      ),
      (
        player: TextEditingController(text: 'Alex'),
        minute: TextEditingController(text: '40'),
        home: false,
      ),
      (
        player: TextEditingController(text: 'David'),
        minute: TextEditingController(text: '75'),
        home: false,
      ),
    ]);
  }

  @override
  void dispose() {
    for (final controller in [_home, _away, _phone, _stake]) {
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
        keyboardType: numeric ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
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

  Future<void> _review() async {
    if (!_form.currentState!.validate()) return;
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
      Get.toNamed(
        Routes.VERSUS_REQUEST_SUCCESS,
        arguments: {'opponentPhone': _phone.text.trim()},
      );
      // await Get.find<MatchDetailController>().versusRequestCall(
      //   opponentPhone: _phone.text.trim(),
      //   betAmount: int.parse(_stake.text.trim()),
      // );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: AppText(
          text: widget.jackpot ? 'Review prediction' : 'Review versus request',
        ),
        content: SingleChildScrollView(
          child: AppText(
            color: AppColors.black,
            lineHeight: 1.4,
            text: widget.jackpot
                ? 'Home ${_home.text} – ${_away.text} Away\n${_goals.map((g) => '${g.home ? "Home" : "Away"}: ${g.player.text}, ${g.minute.text} min').join('\n')}\n\nEntry: 1,000\nPrize: 50,000 \nMatch selection and entry are not available yet. No bet has been placed.'
                : 'Opponent: ${_phone.text}\nEach player: ${_stake.text} \nTotal pot: ${int.parse(_stake.text) * 2} \nAfter accepting, your opponent chooses the match. Team selection follows. A draw loses both stakes.\n\nInvitations are not available yet. No request has been sent.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const AppText(color: AppColors.black, text: 'Back to edit'),
          ),
        ],
      ),
    );
  }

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
          title: widget.jackpot
              ? const AppText(
                  text: 'Jackpot',
                  textSize: 18,
                  fontWeight: FontWeight.w600,
                )
              : null,
          backgroundColor: widget.jackpot ? null : AppColors.backgroundColor,
          surfaceTintColor: widget.jackpot ? null : Colors.transparent,
        ),
        bottomNavigationBar: widget.jackpot
            ? null
            : SafeArea(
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
                        backgroundColor: AppColors.black0D1114,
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
        body: Form(
          key: _form,
          child: ListView(
            padding: const EdgeInsets.all(15),
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: widget.jackpot ? '50,000' : 'Challenge a Friend',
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
                _field('Home team final score', _home, numeric: true),
                _field('Away team final score', _away, numeric: true),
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
                      IconButton(
                        tooltip: 'Remove goal',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => setState(() {
                          final goal = _goals.removeAt(i);
                          goal.player.dispose();
                          goal.minute.dispose();
                        }),
                      ),
                    ],
                  ),
                  _field('Goal ${i + 1}: scorer', _goals[i].player),
                  _field('Goal time (for example 45+2)', _goals[i].minute),
                ],
                OutlinedButton.icon(
                  onPressed: () => setState(
                    () => _goals.add((
                      player: TextEditingController(),
                      minute: TextEditingController(),
                      home: true,
                    )),
                  ),
                  icon: const Icon(Icons.add),
                  label: const AppText(text: 'Add predicted goal'),
                ),
              ] else ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: CustomTextField(
                    controller: _phone,
                    label: 'Opponent phone number',
                    prefixIcon: const Icon(Icons.phone_outlined, size: 16),
                    hintText: 'Enter phone number with country code',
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
                    prefixIcon: const Icon(Icons.payments_outlined, size: 16),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Required';
                      }
                      if (int.tryParse(value) == null || int.parse(value) < 0) {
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
                CommonButton(title: 'Review prediction', onPressed: _review),
                yHeight(16),
                AppText(
                  text: 'Preview only. Betting is not available yet.',
                  textAlign: TextAlign.center,
                  textSize: 15,
                  fontFamily: AppStrings.fontFamilyManrope,
                  color: AppColors.grey676D73,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
