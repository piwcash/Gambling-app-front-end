import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class LoadAvailableJobShimmer extends StatelessWidget {
  const LoadAvailableJobShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: 2,
        itemBuilder: (context, index) => CommonMaterialCard(
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _headerRow(),
                yHeight(8.h),
                _shimmerBox(width: 200.w, height: 10.h),
                yHeight(20.h),
                _infoSection(),
                yHeight(20.h),
                _buttonRow(),
              ],
            ),
          ),
        ).paddingSymmetric(horizontal: 15.w, vertical: 10.h),
      ),
    );
  }

  /// Header Row
  Widget _headerRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _shimmerBox(width: 130.w, height: 20.h),
        _shimmerBox(width: 80.w, height: 20.h),
      ],
    );
  }

  /// Info Lines Section
  Widget _infoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _shimmerBox(width: 170.w, height: 15.h),
        yHeight(10.h),
        _shimmerBox(width: 145.w, height: 15.h),
        yHeight(10.h),
        _shimmerBox(width: 125.w, height: 15.h),
      ],
    );
  }

  /// Button Row
  Widget _buttonRow() {
    return Row(
      children: [
        Expanded(child: _shimmerBox(height: 33.h)),
        xWidth(25.w),
        Expanded(child: _shimmerBox(height: 33.h)),
      ],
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
