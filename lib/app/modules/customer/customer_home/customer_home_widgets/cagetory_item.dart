import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryItem extends StatelessWidget {
  final String? categoryName;
  final String? image;
  const CategoryItem({super.key, this.categoryName, this.image});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomCacheNetworkImage(
          borderRadius: 7,
          fit: BoxFit.cover,
          img: image!.isEmpty
              ? AppStrings.userImageUrl
              : "${Constants.categoryPathUrl}$image",
          width: context.width * 0.7,
          height: context.height * 0.13,
        ),
        yHeight(8.spMin),
        AppText(
          text: categoryName ?? "",
          textSize: 15.spMin,
          fontWeight: FontWeight.w500,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
        ),
      ],
    );
  }
}
