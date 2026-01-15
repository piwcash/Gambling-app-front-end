import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_padding_container.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobRecentViewTile extends StatelessWidget {
  const JobRecentViewTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width * 0.85,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          CommonPaddingContainer(
            padding: EdgeInsets.all(15.w),
            child: Row(
              children: [
                CustomCacheNetworkImage(
                  img: AppStrings.userNetworkImg,
                  size: 70.w,
                  shape: ImageShape.circle,
                ),

                xWidth(15.w),

                AppText(text: "DivineThyme Cleaning", textSize: 18.spMin),
              ],
            ),
          ),

          Row(children: []),
        ],
      ),
    );
  }
}
