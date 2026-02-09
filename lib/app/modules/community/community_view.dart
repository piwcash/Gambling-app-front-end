import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/community/community_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_assets.dart';
import '../widgets/app_text.dart';
import '../widgets/common_back_app_bar.dart';

class CommunityView extends GetView<CommunityController> {
  const CommunityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(
        title: AppStrings.community,
        actions: [
          InkWell(child: AppAssets.iconsBell.svg()),
          xWidth(14.w),
          InkWell(
            child: AppAssets.iconsIconMessageActive.svg(color: Colors.black),
          ),
          xWidth(12.w),
        ],
      ),
      body: Column(
        children: [
          _customTabs(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 11,horizontal: 16),
            child: Row(
              children: [
                AppText(
                  text: AppStrings.askTheCommunity,
                  textSize: 14.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
                xWidth(8.w),
                AppText(
                  text: AppStrings.askHere,
                  textSize: 14.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey6A7282,
                ),
                Spacer(),
                GestureDetector(
                  onTap: null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.yellowFDC700,

                      borderRadius: BorderRadius.circular(6),
                    ),
                    alignment: Alignment.center,
                    child: AppText(
                      text: AppStrings.post,
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          yHeight(8.h),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
            child: SizedBox(
              height: 24.h,
              child: ListView.builder(itemBuilder: (context, index) {
                return  SizedBox(
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: null,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.yellowFDC700,

                            borderRadius: BorderRadius.circular(6),
                          ),
                          alignment: Alignment.center,
                          child: AppText(
                            text: controller.subTabs[index],
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      SizedBox(width: 14.w,)
                    ],
                  ),
                );
              },itemCount:controller.subTabs.length,scrollDirection: Axis.horizontal,),
            ),
          ),
          Expanded(child: ListView.builder(itemBuilder: (context, index) {

            return projectCard(context);
          },itemCount: 5,))



        ],
      ),
    );
  }

  Widget _customTabs() {
    return Obx(() {
      return Column(
        children: [
          Divider(height: 1),
          Row(
            children: List.generate(controller.tabs.length, (index) {
              final isSelected = controller.selectedTab.value == index;

              return Expanded(
                child: Row(
                  children: [
                    // TAB
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          controller.selectedTab.value = index;
                        },
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 12),

                            AppText(
                              text: controller.tabs[index],
                              textSize: 14.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              color: AppColors.black,
                            ),

                            const SizedBox(height: 8),

                            Stack(
                              children: [
                                const Divider(height: 1),
                                SizedBox(
                                  height: 10,
                                  width: double.infinity,
                                  child: _tabIndicator(isSelected),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // VERTICAL BAR (not for last tab)
                    if (index != controller.tabs.length - 1)
                      Container(
                        width: 1,
                        height: 16,
                        color: AppColors.greyE5E7EB,
                      ),
                  ],
                ),
              );
            }),
          ),
        ],
      );
    });
  }
  Widget projectCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE

          AppText(
            text: "New kitchen Remodel",
            textSize: 16.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.blue101828,
          ),

          const SizedBox(height: 12),

          /// IMAGE (Before / After)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child:
              AppAssets.imagesSample.png(height: 150.h),
          ),

          const SizedBox(height: 12),

          /// PRICE + TIME
          Row(
            children:  [

              AppText(
                text: "\$45k",
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
              SizedBox(width: 6),
              AppText(
                text:  "- Completed in 3 Weeks",
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.blue4A5565,
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// LOCATION + LIKE + ACTION
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 18),
              const SizedBox(width: 4),
              const Text("Visst, CA"),

              const Spacer(),

              Row(
                children: const [
                  Icon(Icons.thumb_up_alt_outlined, size: 18),
                  SizedBox(width: 4),
                  Text("24 Like"),
                ],
              ),

              const SizedBox(width: 12),

              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.orange),
                ),
                child: const Text(
                  "Ask About This",
                  style: TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget _tabIndicator(bool isSelected) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isSelected ? 1 : 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // LINE
          Container(
            height: 3,
            width: double.infinity,
            color: AppColors.orangeF9A200,
          ),

          // TRIANGLE
          CustomPaint(
            size: const Size(10, 6),
            painter: TrianglePainter(color: AppColors.orangeF9A200),
          ),
        ],
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
