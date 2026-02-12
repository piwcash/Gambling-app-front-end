import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';

import '../../../constants/app_assets.dart';
import '../../widgets/app_text.dart';

class QAQuestionCard extends StatelessWidget {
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

  final VoidCallback? onLike;
  final VoidCallback? onViewAll;

  const QAQuestionCard({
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
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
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
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(userImage),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: userName,
                      fontWeight: FontWeight.w600,
                      textSize: 14.spMin,
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(Icons.access_time,
                            size: 14, color: AppColors.grey733E0A),
                        const SizedBox(width: 4),
                        AppText(
                          text: timeAgo,
                          textSize: 12.spMin,
                          color: AppColors.grey733E0A,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              if (isFastResponse) _badge("Fast Response", Colors.blue),
              if (isTrending) ...[
                const SizedBox(width: 6),
                _badge("Trending", Colors.orange),
              ],
            ],
          ),

          const SizedBox(height: 12),

          /// QUESTION
          AppText(
            text: question,
            textSize: 16.spMin,
            fontWeight: FontWeight.w600,
            color: AppColors.blue101828,
          ),

          const SizedBox(height: 12),

          /// TOP ANSWER
          Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 16),
              const SizedBox(width: 6),
              AppText(
                text: AppStrings.topAnswer,
                textSize: 12.spMin,
                color: Colors.green,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// ANSWER CARD
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AppText(
                      text: answerAuthor,
                      fontWeight: FontWeight.w600,
                    ),
                    if (isPro) ...[
                      const SizedBox(width: 6),
                      _badge("Pro", Colors.blue),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                AppText(
                  text: answerText,
                  textSize: 14.spMin,
                  color: AppColors.blue4A5565,
                ),
                const SizedBox(height: 8),
                AppText(
                  text: "$upvotes upvotes",
                  textSize: 12.spMin,
                  color: AppColors.grey733E0A,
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
                    AppAssets.iconsThumbsUp.svg(width: 18, height: 18),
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
              GestureDetector(
                onTap: onViewAll,
                child: AppText(
                  text: AppStrings.viewAllAnswers,
                  textSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: AppText(
        text: text,
        textSize: 11.spMin,
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}