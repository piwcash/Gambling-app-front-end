import 'package:capturepro/app/modules/customer/customer_more/customer_badge/custom_badge_widget/custom_badge_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class RecentChatShimmer extends StatelessWidget {
  const RecentChatShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: 4,
        itemBuilder: (context, index) => Row(
          children: [
            Container(
              width: 50.w,
              height: 50.w,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
            ),
            xWidth(10.spMin),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 120.w,
                  height: 18.spMin,
                  color: Colors.grey[300],
                ),
                yHeight(5.spMin),
                Container(
                  width: 180.w,
                  height: 14.spMin,
                  color: Colors.grey[300],
                ),
              ],
            ),
          ],
        ).paddingSymmetric(horizontal: 17, vertical: 10),
      ),
    );
  }
}
