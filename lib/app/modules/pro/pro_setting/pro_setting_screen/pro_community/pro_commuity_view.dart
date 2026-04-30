import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_community/pro_community_controller.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_community/pro_community_screen/pro_QAQuestion_view..dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_community/pro_community_screen/pro_community_project_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_community/pro_community_screen/pro_cost_guide_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_community/pro_community_screen/pro_spotlight_view..dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../constants/app_assets.dart';
import '../../../../../routes/app_pages.dart';
import '../../../../widgets/app_text.dart';
import '../../../../widgets/common_back_app_bar.dart';

class ProCommunityView extends GetView<ProCommunityController> {
  const ProCommunityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(
        title: AppStrings.community,
        actions: [
          InkWell(
            onTap: () {
              Get.toNamed(Routes.PRO_NOTIFICATION);
            },
            child: AppAssets.iconsBell.svg(width: 24, height: 24),
          ),
          xWidth(10.w),
          InkWell(
            onTap: () {
              Get.toNamed(Routes.CUSTOMER_INBOX);
            },
            child: AppAssets.iconsIconMessageActive.svg(
              width: 24,
              height: 24,
              color: Colors.black,
            ),
          ),
          xWidth(12.w),
        ],
      ),
      body: GetBuilder<ProCommunityController>(
        builder: (controller) => Column(
          children: [
            _customTabs(),
            Expanded(
              child: GetBuilder<ProCommunityController>(
                id: 'mainTabs',
                builder: (ctrl) {
                  return IndexedStack(
                    index: ctrl.selectedTab.value,
                    children: [
                      ProProjectsTabView(),
                      ProQnATabView(),
                      ProSpotlightTabView(),
                      ProCostGuideView(),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _customTabs() {
    return Column(
      children: [
        const Divider(height: 1),
        GetBuilder<ProCommunityController>(
          id: 'mainTabs',
          builder: (ctrl) {
            return Row(
              children: List.generate(ctrl.tabs.length, (index) {
                final isSelected = ctrl.selectedTab.value == index;

                return Expanded(
                  child: Row(
                    children: [
                      // TAB
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            ctrl.changeTab(index);
                          },
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 12),
                              AppText(
                                text: ctrl.tabs[index],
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
                      if (index != ctrl.tabs.length - 1)
                        Container(
                          width: 1,
                          height: 16,
                          color: AppColors.greyE5E7EB,
                        ),
                    ],
                  ),
                );
              }),
            );
          },
        ),
      ],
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
