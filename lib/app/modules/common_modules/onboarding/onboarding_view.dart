import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/choose_interface_dialog.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_onboarding_scaffold.dart';
import 'package:capturepro/app/modules/widgets/onboard_title_subtitle_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(OnboardingController());
    return CustomOnboardingScaffold(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // ⭐ IMPORTANT
        children: [
          SizedBox(
            height: context.height * 0.6, // 👈 FIXED HEIGHT
            child: PageView.builder(
              controller: controller.pageController,
              itemCount: AppStrings.onboardingList.length,
              onPageChanged: controller.onPageChanged,
              itemBuilder: (context, index) {
                final item = AppStrings.onboardingList[index];

                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      child: item.img.png(
                        height: context.height * .35,
                        // width: context.width * .9,
                        fit: BoxFit.cover,
                      ),
                    ),
                    20.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: OnboardTitleSubtitleWidget(
                        title: item.title,
                        subtitle: item.subtitle,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          30.verticalSpace,

          /// DOTS
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                AppStrings.onboardingList.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: controller.currentIndex.value == index ? 25 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: controller.currentIndex.value == index
                        ? AppColors.blue101828
                        : AppColors.greyD1D5DC,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),

          34.verticalSpace,

          Align(
            alignment: Alignment.bottomCenter,
            child: Obx(() {
              final isLastPage =
                  controller.currentIndex.value ==
                  AppStrings.onboardingList.length - 1;

              if (isLastPage) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: CustomButton(
                    backGroundColor: AppColors.yellowFDC700,
                    width: context.width,
                    borderRadius: 12,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    textFontWeight: FontWeight.w500,
                    title: AppStrings.getStarted,
                    onTap:
                        (controller.currentIndex.value <
                            AppStrings.onboardingList.length - 1)
                        ? controller.nextPage
                        : () {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.transparent,
                              isScrollControlled: true,
                              builder: (_) => const ChooseInterfaceDialog(),
                            );
                          },
                  ),
                );
              }

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomButton(
                        title: AppStrings.skip,
                        backGroundColor: AppColors.white,
                        borderRadius: 12,
                        borderWidth: 1,
                        textFontWeight: FontWeight.w500,
                        borderColor: AppColors.greyD1D5DC,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        // onTap: controller.skip,
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.transparent,
                            isScrollControlled: true,
                            builder: (_) => const ChooseInterfaceDialog(),
                          );
                        },
                      ),
                    ),
                    15.horizontalSpace,
                    Expanded(
                      child: CustomButton(
                        backGroundColor: AppColors.yellowFDC700,
                        borderRadius: 12,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        textFontWeight: FontWeight.w500,
                        title: AppStrings.next,
                        onTap: controller.nextPage,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),

          20.verticalSpace,
        ],
      ),
    );
  }
}
