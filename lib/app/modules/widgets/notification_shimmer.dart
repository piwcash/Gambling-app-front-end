import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class NotificationShimmer extends StatelessWidget {
  const NotificationShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: 3,
      itemBuilder: (context, index) => CommonMaterialCard(
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _shimmerBox(width: 40.w, height: 30.h),
                  xWidth(15.w),
                  _shimmerBox(width: 100.w, height: 10.h),
                ],
              ),
              yHeight(15.h),
              _shimmerBox(width: 200.w, height: 10.h),
              yHeight(20.h),
              Row(
                children: [
                  Expanded(child: _shimmerBox(height: 33.h)),
                  xWidth(25.w),
                  Expanded(child: _shimmerBox(height: 33.h)),
                ],
              ),
            ],
          ),
        ),
      ).paddingSymmetric(vertical: 10.h, horizontal: 18),
    );
  }

  /// Reusable Shimmer Box
  Widget _shimmerBox({
    double? width,
    required double height,
    double radius = 6,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
