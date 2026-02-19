import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class ReviewSubmitShimmer extends StatelessWidget {
  const ReviewSubmitShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: [
          for (var i = 0; i < 3; i++)
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
              width: context.width,
              height: context.height * 0.19,
            ).paddingOnly(bottom: 10.h),
        ],
      ),
    );
  }
}
