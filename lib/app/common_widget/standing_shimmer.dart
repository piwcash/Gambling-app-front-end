import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class StandingShimmer extends StatelessWidget {
  const StandingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.black0D1114,
      highlightColor: AppColors.grey1C2024,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(7.r),
            child: AspectRatio(
              aspectRatio: 0.83,
              child: Container(
                color: AppColors.white,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack(
                      children: [
                        for (final point in _shimmerPlayerPoints)
                          Positioned(
                            left: constraints.maxWidth * point.dx,
                            top: constraints.maxHeight * point.dy,
                            child: Column(
                              children: [
                                Container(
                                  width: 26.w,
                                  height: 26.w,
                                  decoration: const BoxDecoration(
                                    color: AppColors.black0D1114,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                yHeight(4.h),
                                _ShimmerBox(width: 52.w, height: 10),
                              ],
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          yHeight(13.h),
          Row(
            children: [
              const Expanded(child: _ShimmerBox(height: 48)),
              xWidth(12.w),
              const Expanded(child: _ShimmerBox(height: 48)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  final double? width;
  final double height;

  const _ShimmerBox({this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(7.r),
      ),
    );
  }
}

const List<Offset> _shimmerPlayerPoints = [
  Offset(0.44, 0.08),
  Offset(0.08, 0.28),
  Offset(0.32, 0.28),
  Offset(0.56, 0.28),
  Offset(0.80, 0.28),
  Offset(0.20, 0.46),
  Offset(0.66, 0.46),
  Offset(0.10, 0.66),
  Offset(0.44, 0.65),
  Offset(0.78, 0.66),
  Offset(0.44, 0.82),
];
