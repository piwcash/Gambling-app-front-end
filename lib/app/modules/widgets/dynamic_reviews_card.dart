import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class DynamicReviewsCard extends StatelessWidget {
  const DynamicReviewsCard({
    super.key,

    required this.averageRating,
    required this.totalReviews,
    required this.ratingCounts,
    this.cardColor = const Color(0xFFF3F4F6),
    this.fillColor = Colors.black,
    this.trackColor = const Color(0xFFD1D5DB),
    this.starColor = const Color(0xFFFDC700),
  });

  final double averageRating;
  final int totalReviews;
  final Map<int, int> ratingCounts;
  final Color cardColor;
  final Color fillColor;
  final Color trackColor;
  final Color starColor;

  @override
  Widget build(BuildContext context) {
    final safeTotal = totalReviews <= 0 ? 1 : totalReviews;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 15.h),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppText(
                text: averageRating.toStringAsFixed(1),
                textSize: 30.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
              ),
              xWidth(6.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(5, (index) {
                      final filled = (index + 1) <= averageRating.round();
                      return Padding(
                        padding: EdgeInsets.only(right: 2.w),
                        child: Icon(
                          Icons.star,
                          size: 24.spMin,
                          color: filled ? starColor : trackColor,
                        ),
                      );
                    }),
                  ),
                  yHeight(2.h),
                  AppText(
                    text: 'Based on $totalReviews reviews',
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey6A7282,
                  ),
                ],
              ),
            ],
          ),

          yHeight(10.h),
          ...List.generate(5, (index) {
            final star = 5 - index;
            final count = ratingCounts[star] ?? 0;
            final progress = (count / safeTotal).clamp(0.0, 1.0);

            return Padding(
              padding: EdgeInsets.only(bottom: 7.h),
              child: Row(
                children: [
                  SizedBox(
                    width: 5.w,
                    child: AppText(
                      text: '$star',
                      textSize: 12.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  xWidth(4.w),
                  Icon(Icons.star, size: 10.spMin, color: starColor),
                  xWidth(10.w),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: Stack(
                        children: [
                          Container(height: 6.h, color: trackColor),
                          FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: progress,
                            child: Container(height: 6.h, color: fillColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
