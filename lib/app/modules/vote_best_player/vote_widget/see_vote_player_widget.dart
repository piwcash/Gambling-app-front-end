import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/custom_cache_networking_image.dart';
import 'package:sportbetting/app/common_widget/player_back_icon.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/vote_best_player/vote_screen/vote_best_player_controller.dart';

class SeeVotePlayerWidget extends GetView<VoteBestPlayerController> {
  final VotePlayerDetail player;
  final VoidCallback? onConfirmVote;

  const SeeVotePlayerWidget({
    super.key,
    this.player = defaultVotePlayerDetail,
    this.onConfirmVote,
  });

  @override
  Widget build(BuildContext context) {
    final detail = controller.playerDetailModel?.data;
    final selectedPlayer = controller.selectedPlayer.value;
    final playerDetail = VotePlayerDetail(
      name:
          detail?.player?.displayName ??
          detail?.player?.name ??
          selectedPlayer?.name ??
          player.name,
      club: detail?.team?.name ?? selectedPlayer?.team ?? player.club,
      position: detail?.player?.positionId == null
          ? player.position
          : 'Position ${detail!.player!.positionId}',
      number: selectedPlayer?.jerseyNumber ?? player.number,
      rank: detail?.rank ?? player.rank,
      voteTitle: detail?.voteLabel ?? controller.selectedVoteLabel,
      balanceVotes:
          int.tryParse(detail?.userBalance.toString() ?? "0") ??
          player.balanceVotes,
      voteCost: detail?.voteCost ?? player.voteCost,
      image: detail?.player?.imagePath ?? selectedPlayer?.imagePath ?? '',
      clubIcon: detail?.team?.imagePath ?? '',
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              yHeight(24.h),
              BackIconButton(),
              _PlayerHero(player: playerDetail),
              yHeight(15.h),
              _PlayerMeta(player: playerDetail),
              yHeight(10.h),
              AppText(
                text: playerDetail.name,
                color: AppColors.whiteFCFDFD,
                textSize: 32.spMin,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
                maxlines: 1,
              ),
              yHeight(15.h),
              _VoteSummaryCard(player: playerDetail),
              const Spacer(),
              CommonButton(
                title: AppStrings.confrimVote,
                onPressed: onConfirmVote ?? controller.onSeeVoteConfirmTap,
              ),
              yHeight(36.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayerHero extends StatelessWidget {
  final VotePlayerDetail player;

  const _PlayerHero({required this.player});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 220.h,
        width: double.infinity,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            _StackedPlayerImage(image: player.image),
            Positioned.fill(child: bottomImageFade()),
          ],
        ),
      ),
    );
  }
}

class _StackedPlayerImage extends StatelessWidget {
  final String image;

  const _StackedPlayerImage({required this.image});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -40.h,
      child: CustomCacheNetworkImage(
        img: image,
        width: context.width,
        height: 260.h,
        fit: BoxFit.contain,
        shape: ImageShape.rectangle,
      ),
    );
  }
}

Widget bottomImageFade() {
  return Align(
    alignment: Alignment.bottomCenter,
    child: SizedBox(
      height: 100.h,
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.backgroundColor.withValues(alpha: 0),
              AppColors.backgroundColor.withValues(alpha: 0.82),
              AppColors.backgroundColor,
            ],
            stops: const [0, 0.55, 1],
          ),
        ),
      ),
    ),
  );
}

class _PlayerMeta extends StatelessWidget {
  final VotePlayerDetail player;
  const _PlayerMeta({required this.player});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomCacheNetworkImage(
          img: player.clubIcon,
          width: 55.w,
          height: 55.w,
          fit: BoxFit.contain,
          shape: ImageShape.circle,
        ),
        xWidth(9.w),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: player.club,
                  color: AppColors.grey929292,
                  textSize: 18.spMin,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
                yHeight(2.h),
                AppText(
                  text: '${player.position} · #${player.number}',
                  color: AppColors.grey929292,
                  textSize: 18.spMin,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
              ],
            ),
          ),
        ),
        _RankBadge(rank: player.rank),
      ],
    );
  }
}

class _RankBadge extends StatelessWidget {
  final int rank;

  const _RankBadge({required this.rank});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45.w,
      height: 39.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            text: 'Rank',
            color: AppColors.grey929292,
            textSize: 12.spMin,
            fontWeight: FontWeight.w400,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
          AppText(
            text: '#$rank',
            textSize: 20.spMin,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ],
      ),
    );
  }
}

class _VoteSummaryCard extends StatelessWidget {
  final VotePlayerDetail player;

  const _VoteSummaryCard({required this.player});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(19.w, 15.h, 19.w, 15.h),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(7.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _SummaryItem(
                  label: 'Your Vote',
                  value: player.voteTitle,
                  valueGradient: const LinearGradient(
                    colors: [
                      Color(0xFF1EF366),
                      Color(0xFFD0FD0C),
                      Color(0xFFFF383A),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 43.h,
                color: AppColors.white.withValues(alpha: 0.08),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 22.w),
                  child: _SummaryItem(
                    label: 'Your Balance',
                    value: '${player.balanceVotes} Votes',
                  ),
                ),
              ),
            ],
          ),
          yHeight(12.h),
          AppAssets.iconsHLine.svg(),
          yHeight(10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppAssets.iconsVoteInfo.svg(width: 18.w),
              xWidth(7.w),
              Expanded(
                child: AppText(
                  text:
                      '${player.voteCost} vote will be deducted from your balance.',
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  final Gradient? valueGradient;

  const _SummaryItem({
    required this.label,
    required this.value,
    this.valueGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: label,
          color: AppColors.grey929292,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
        yHeight(5.h),
        valueGradient == null
            ? AppText(
                text: value,
                color: AppColors.whiteFCFDFD,
                textSize: 24.spMin,
                fontWeight: FontWeight.w600,
                fontFamily: AppStrings.fontFamilyManrope,
                maxlines: 1,
              )
            : ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => valueGradient!.createShader(
                  Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                ),
                child: AppText(
                  text: value,
                  color: AppColors.whiteFCFDFD,
                  textSize: 24.spMin,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
              ),
      ],
    );
  }
}

const VotePlayerDetail defaultVotePlayerDetail = VotePlayerDetail(
  name: 'Rasmus Hojlund',
  club: 'Manchester United',
  position: 'Midfielder',
  number: 8,
  rank: 1,
  voteTitle: 'Best Player',
  balanceVotes: 120,
  voteCost: 1,
  image: AppAssets.imagesFullPlayerImage,
  clubIcon: AppAssets.imagesManchester,
);

class VotePlayerDetail {
  final String name;
  final String club;
  final String position;
  final int number;
  final int rank;
  final String voteTitle;
  final int balanceVotes;
  final int voteCost;
  final String image;
  final String clubIcon;

  const VotePlayerDetail({
    required this.name,
    required this.club,
    required this.position,
    required this.number,
    required this.rank,
    required this.voteTitle,
    required this.balanceVotes,
    required this.voteCost,
    required this.image,
    required this.clubIcon,
  });
}
