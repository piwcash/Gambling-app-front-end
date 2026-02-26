import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common/util/exports.dart';
import '../../constants/app_assets.dart';
import '../../routes/app_pages.dart';
import 'custom_cache_network_image_widget.dart';

class AllQuotesRecievedSheet extends StatelessWidget {
  const AllQuotesRecievedSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final List<QuoteModel> quotes = [
      QuoteModel(
        name: 'John Smith',
        rating: 4.5,
        reviews: 139,
        category: '245 jobs',
        description:
        'I have over 10 years of experience in kitchen renovations. I can complete this project within 5 weeks with high-quality materials.',
        price: '\$175',
        estimatedTime: '2-3 Hours',
        availability: 'Today at 2 PM',
      ),
      QuoteModel(
        name: 'Mike Davis',
        rating: 4.2,
        reviews: 98,
        category: '180 jobs',
        description:
        'Experienced kitchen remodeler with attention to detail and premium finishing.',
        price: '\$150',
        estimatedTime: '3-4 Hours',
        availability: 'Tomorrow at 10 AM',
      ),
      QuoteModel(
        name: 'Sarah Johnson',
        rating: 4.8,
        reviews: 210,
        category: '300 jobs',
        description:
        'Professional renovation specialist ensuring quality and timely completion.',
        price: '\$220',
        estimatedTime: '4-5 Hours',
        availability: 'Today at 5 PM',
      ),
    ];

    return SafeArea(
      child: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height * 0.5,
        padding: const EdgeInsets.only(top: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(22.r),
          ),
        ),
        child: Column(
          children: [
            /// Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  textTitle(
                    title: '${quotes.length} Quotes Received',
                    size: 24,
                    fontFamily: AppStrings.fontFamilySFPro,
                    color: AppColors.black0A0A0A,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: AppAssets.iconsCancel.svg(
                      color: AppColors.black,
                      width: 24,
                      height: 24,
                    ),
                  ),
                ],
              ),
            ),

            yHeight(20.spMin),

            /// List Builder
            Expanded(
              child: ListView.builder(
                itemCount: quotes.length,
                padding: const EdgeInsets.only(bottom: 20),
                itemBuilder: (context, index) {
                  final quote = quotes[index];

                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.spMin),
                    child: professionalCard(
                      quote: quote,
                      onAccept: () {
                        Get.back();
                      },
                      onMessage: () {
                        Get.toNamed(Routes.CUSTOMER_INBOX);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget professionalCard({
    required QuoteModel quote,
    required VoidCallback onAccept,
    required VoidCallback onMessage,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greyD1D5DC, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Profile Row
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
                    textTitle(
                      title: quote.name,
                      size: 20,
                      color: AppColors.black0A0A0A,
                      fontWeight: FontWeight.w500,
                    ),
                    yHeight(4.spMin),
                    Row(
                      children: [
                        AppAssets.iconsShineStar.png(
                            width: 16, height: 16),
                        xWidth(4.spMin),
                        textTitle(
                          title: '${quote.rating}',
                          size: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black0A0A0A,
                        ),
                        xWidth(4.spMin),
                        textTitle(
                          title: '(${quote.reviews} reviews)',
                          size: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        xWidth(8.spMin),
                        AppAssets.iconsMilestoneCheck.svg(
                          width: 16,
                          height: 16,
                        ),
                        xWidth(4.spMin),
                        textTitle(
                          title: quote.category,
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

          /// Description
          textTitle(
            title: quote.description,
            size: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.darkGrey515D6C,
          ),

          yHeight(20),

          /// Price & Time
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText(
                    text: "Price",
                    textSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  AppText(
                    text: quote.price,
                    textSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              xWidth(40.spMin),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText(
                    text: "Estimated Time",
                    textSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  AppText(
                    text: quote.estimatedTime,
                    textSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ],
          ),

          const Divider(),

          yHeight(12.spMin),

          /// Availability
          RichText(
            text: TextSpan(
              text: "Available:",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.grey6A7282,
              ),
              children: [
                TextSpan(
                  text: " ${quote.availability}",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.blue101828,
                  ),
                ),
              ],
            ),
          ),

          yHeight(12),

          /// Buttons
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  height: 43,
                  borderRadius: 16,
                  borderColor: AppColors.greyE4E4E4,
                  backGroundColor: AppColors.white,
                  title: 'Message',
                  textSize: 16,
                  textFontWeight: FontWeight.w500,
                  onTap: onMessage,
                ),
              ),
              xWidth(12.spMin),
              Expanded(
                child: CustomButton(
                  height: 43,
                  backGroundColor: AppColors.yellowFECA38,
                  title: 'Accept Quote',
                  textSize: 16,
                  textFontWeight: FontWeight.w500,
                  onTap: onAccept,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// MODEL
class QuoteModel {
  final String name;
  final double rating;
  final int reviews;
  final String category;
  final String description;
  final String price;
  final String estimatedTime;
  final String availability;

  QuoteModel({
    required this.name,
    required this.rating,
    required this.reviews,
    required this.category,
    required this.description,
    required this.price,
    required this.estimatedTime,
    required this.availability,
  });
}

/// Text Helper
AppText textTitle({
  String? title,
  double? size,
  String? fontFamily,
  FontWeight? fontWeight,
  dynamic color,
}) {
  return AppText(
    text: title ?? '',
    textSize: size ?? 16.spMin,
    fontFamily: fontFamily ?? AppStrings.fontFamilyRocGrotesk,
    fontWeight: fontWeight ?? FontWeight.w500,
    color: color ?? AppColors.darkGrey515D6C,
  );
}