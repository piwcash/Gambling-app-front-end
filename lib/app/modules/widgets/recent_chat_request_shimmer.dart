import 'package:flutter/material.dart';
import 'package:get/utils.dart';
import 'package:shimmer/shimmer.dart';

class RecentChatRequestShimmer extends StatelessWidget {
  const RecentChatRequestShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: context.width,
        height: 130,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
      ).paddingSymmetric(horizontal: 15, vertical: 5),
    );
  }
}
