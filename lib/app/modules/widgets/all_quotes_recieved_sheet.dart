import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

import '../../common/util/exports.dart';
import '../../constants/app_assets.dart';


import 'custom_cache_network_image_widget.dart';

class AllQuotesRecievedSheet extends StatelessWidget {
  const AllQuotesRecievedSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: true,
        child: Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.5,
          padding: EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: textTitle(
                  title: '5 Quotes Received',
                  size: 20,
                  color: AppColors.black0A0A0A,
                  fontWeight: FontWeight.w600,
                ),
              ),

              yHeight(20.spMin),

              // Professional Cards List
              professionalCard(
                name: 'John Smith',
                rating: 4.5,
                reviews: 139,
                category: '245 jobs',
                description:
                'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
              ),

              yHeight(12.spMin),

              professionalCard(
                name: 'Mike Davis',
                rating: 4.5,
                reviews: 139,
                category: '245 jobs',
                description:
                'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
              ),

              yHeight(12.spMin),

              professionalCard(
                name: 'Sarah Johnson',
                rating: 4.5,
                reviews: 139,
                category: '245 jobs',
                description:
                'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
              ),

              yHeight(12.spMin),

              professionalCard(
                name: 'John Smith',
                rating: 4.5,
                reviews: 139,
                category: '245 jobs',
                description:
                'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
              ),

              yHeight(24.spMin),
                    ]),
          ),
    ));
  }
    Widget professionalCard({
      required String name,
      required double rating,
      required int reviews,
      required String category,
      required String description,
    }) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 18),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.greyD1D5DC, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomCacheNetworkImage(
                  img: AppStrings.userNetworkImg,
                  shape: ImageShape.circle,
                  size: 50.w,
                ),
                xWidth(12.spMin),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          textTitle(
                            title: name,
                            size: 20,
                            color: AppColors.black0A0A0A,
                            fontWeight: FontWeight.w500,
                          ),
                          Spacer(),
                          AppAssets.iconsBookmark.svg(width: 14, height: 18),
                        ],
                      ),
                      yHeight(4.spMin),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 16),
                          xWidth(4.spMin),
                          textTitle(
                            title: '$rating',
                            size: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black0A0A0A,
                          ),
                          xWidth(4.spMin),
                          textTitle(
                            title: '($reviews reviews)',
                            size: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          xWidth(8.spMin),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppColors.darkGrey515D6C,
                              shape: BoxShape.circle,
                            ),
                          ),
                          xWidth(8.spMin),
                          textTitle(
                            title: category,
                            size: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black0A0A0A,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            yHeight(12.spMin),
            textTitle(
              title: description,
              size: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.darkGrey515D6C,
            ),
          ],
        ),
      );
    }










    }

  AppText textTitle({
    String? title,
    double? size,
    String? fontFamily,
    FontWeight? fontWeight,
    dynamic color,
  }) {
    return AppText(
      text: title!,
      textSize: size ?? 16.spMin,
      fontFamily: fontFamily ?? AppStrings.fontFamilyRocGrotesk,
      fontWeight: fontWeight ?? FontWeight.w500,
      color: color ?? AppColors.darkGrey515D6C,
    );
  }



