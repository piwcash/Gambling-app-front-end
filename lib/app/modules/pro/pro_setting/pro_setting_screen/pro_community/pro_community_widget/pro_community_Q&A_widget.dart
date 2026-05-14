import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/models/question_listing_model.dart';
import 'package:capturepro/app/modules/widgets/all_community_answer.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import '../../../../../../constants/app_assets.dart';
import '../../../../../widgets/app_text.dart';

class ProQAQuestionCard extends StatelessWidget {
  final String userName;
  final String userImage;
  final String timeAgo;
  final String question;
  final bool isFastResponse;
  final bool isTrending;
  final String answerAuthor;
  final bool isPro;
  final String answerText;
  final int upvotes;
  final int likes;
  final int answersCount;
  final String? ownerImage;
  final VoidCallback? onLike;
  final VoidCallback? onViewAll;
  final VoidCallback? onSend;
  final TextEditingController? answerController;
  final List<Answers>? allAnser;
  final int? isLike;

  const ProQAQuestionCard({
    super.key,
    required this.userName,
    required this.userImage,
    required this.timeAgo,
    required this.question,
    required this.answerAuthor,
    required this.answerText,
    required this.upvotes,
    required this.likes,
    required this.answersCount,
    this.isFastResponse = false,
    this.isTrending = false,
    this.isPro = false,
    this.onLike,
    this.onViewAll,
    this.onSend,
    this.ownerImage,
    this.answerController,
    this.allAnser,
    this.isLike,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// USER HEADER
          Row(
            children: [
              CustomCacheNetworkImage(
                img: userImage,
                width: 50,
                height: 50,
                borderRadius: 30,
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppText(
                        text: userName,
                        maxLength: 10,
                        fontWeight: FontWeight.w500,
                        textSize: 18.spMin,
                      ),
                      xWidth(3.w),
                      if (isFastResponse) _badge("Fast Response", Colors.blue),
                      if (isTrending) ...[
                        const SizedBox(width: 3),
                        _badge("Trending", Colors.orange),
                      ],
                    ],
                  ),

                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: AppColors.blue4A5565,
                      ),

                      const SizedBox(width: 4),
                      AppText(
                        text: timeAgo,
                        textSize: 12.spMin,
                        color: AppColors.blue4A5565,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// QUESTION
          AppText(
            text: question,
            textSize: 16.spMin,
            fontWeight: FontWeight.w500,
            color: AppColors.blue101828,
          ),

          const SizedBox(height: 12),

          /// TOP ANSWER
          if (answerText.isNotEmpty)
            Row(
              children: [
                AppAssets.iconsCircleCheck.svg(
                  color: AppColors.green00C951,
                  width: 16,
                  height: 16,
                ),
                // color: Colors.green, size: 16),
                const SizedBox(width: 6),
                AppText(
                  text: AppStrings.topAnswer,
                  textSize: 12.spMin,
                  color: AppColors.green00C951,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),

          const SizedBox(height: 8),

          /// ANSWER CARD
          if (answerText.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar/Icon stays on the left
                  CustomCacheNetworkImage(
                    img: "${Constants.profilePhotoPathUrl}/${ownerImage ?? ""}",
                    width: 25,
                    height: 25,
                    borderRadius: 20,
                  ),

                  SizedBox(width: 10.w),

                  // Everything on the right is aligned to the author text start
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Author name
                        AppText(
                          text: answerAuthor,
                          textSize: 14.spMin,
                          fontWeight: FontWeight.w500,
                        ),

                        // Pro badge directly under author, aligned to same start
                        if (isPro) ...[
                          SizedBox(height: 6.h),
                          _badge("Pro", Colors.blue),
                        ],

                        SizedBox(height: 8.h),

                        // Answer text aligned with author start
                        AppText(
                          text: answerText,
                          textSize: 14.spMin,
                          color: AppColors.blue4A5565,
                          height: 1.35,
                        ),

                        SizedBox(height: 10.h),

                        // Upvotes aligned with author start
                        AppText(
                          text: "$upvotes upvotes",
                          textSize: 12.spMin,
                          color: AppColors.blue4A5565,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 12),

          /// FOOTER ACTIONS
          Row(
            children: [
              GestureDetector(
                onTap: onLike,
                child: Row(
                  children: [
                    (isLike == 0)
                        ? AppAssets.iconsThumbsUp.svg(width: 18, height: 18)
                        : AppAssets.iconsLikeFill.svg(width: 16, height: 16),
                    const SizedBox(width: 4),
                    AppText(
                      textSize: 14,
                      text: "$likes Like",
                      color: AppColors.grey733E0A,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Row(
                children: [
                  AppAssets.iconsMessageCirclePlus.svg(width: 18, height: 18),
                  const SizedBox(width: 4),
                  AppText(
                    textSize: 14,
                    text: "$answersCount answers",
                    color: AppColors.grey733E0A,
                  ),
                ],
              ),
              const Spacer(),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.greyE5E7EB),
                  color: AppColors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: GestureDetector(
                  onTap: () {
                    if (allAnser?.isEmpty ?? true) {
                    } else {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        builder: (_) =>
                            AllCommunityAnswer(allAnser: allAnser ?? []),
                      );
                    }
                  },
                  child: AppText(
                    text: AppStrings.viewAllAnswers,
                    textSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          yHeight(5),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
                  controller: answerController,
                  decoration: InputDecoration(
                    hintText: AppStrings.enterAnswer,
                    hintStyle: TextStyle(
                      fontSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              xWidth(15.w),

              /// Submit
              SizedBox(
                height: 34.w,
                width: 60.h,
                child: CustomButton(
                  title: AppStrings.send,
                  textSize: 12,
                  onTap: onSend,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _badge(String text, Color color) {
    final t = text.toLowerCase();
    final isTrending = t.contains('trending');
    final isPro = t.contains('pro');
    final isFast = t.contains('fast');

    // Defaults (Fast Response look: outlined)
    Color bgColor = AppColors.white;
    Color borderColor = AppColors.greyE5E7EB;
    Color textColor = AppColors.blue101828;

    // Size defaults
    double vPad = 6.h;
    double hPad = 12.w;
    double radius = 8.r;
    double fontSize = 12.spMin;
    FontWeight fontWeight = FontWeight.w600;

    // Trending: orange filled, a bit wider
    if (isTrending) {
      bgColor = const Color(0xFFF97316);
      borderColor = const Color(0xFFF97316);
      textColor = AppColors.white;

      vPad = 6.h;
      hPad = 7.w;
      radius = 8.r;
      fontSize = 10.spMin;
    }
    // Pro: blue filled, slightly taller + tick
    else if (isPro) {
      bgColor = const Color(0xFF2563EB);
      borderColor = const Color(0xFF2563EB);
      textColor = AppColors.white;

      vPad = 3.h;
      hPad = 3.w;
      radius = 10.r;
      fontSize = 12.spMin;
      fontWeight = FontWeight.w700;
    }
    // Fast Response: outlined, slightly smaller
    else if (isFast) {
      bgColor = AppColors.white;
      borderColor = AppColors.greyE5E7EB;
      textColor = AppColors.blue101828;

      vPad = 5.h;
      hPad = 7.w;
      radius = 8.r;
      fontSize = 12.spMin;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(radius),
        border: (isTrending || isPro)
            ? null
            : Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isPro) ...[
            AppAssets.iconsQAtick.svg(color: textColor, width: 9, height: 9),
            SizedBox(width: 2.w),
          ],
          AppText(
            text: text,
            textSize: fontSize,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: fontWeight,
            color: textColor,
          ),
        ],
      ),
    );
  }
}
