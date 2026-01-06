import 'package:capturepro/app/common/util/exports.dart';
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
                    SizedBox(child: item.img.png(height: context.height * .35)),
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

          /// DOTS
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                AppStrings.onboardingList.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: controller.currentIndex.value == index ? 20 : 8,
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

          24.verticalSpace,

          /// BUTTONS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                CustomButton(
                  title: AppStrings.skip,
                  backGroundColor: AppColors.yellowFDC700,
                ),

                // TextButton(
                //   onPressed: controller.skip,
                //   child: const Text('Skip'),
                // ),
                Obx(
                  () => CustomButton(
                    title:
                        controller.currentIndex.value ==
                            AppStrings.onboardingList.length - 1
                        ? AppStrings.getStarted
                        : AppStrings.next,
                  ),
                ),
                // ElevatedButton(
                //   onPressed: controller.nextPage,
                //   child: Obx(
                //     () => Text(
                //       controller.currentIndex.value ==
                //               AppStrings.onboardingList.length - 1
                //           ? 'Get Started'
                //           : 'Next',
                //     ),
                //   ),
                // ),
              ],
            ),
          ),

          24.verticalSpace,
        ],
      ),
    );
  }
}

// class OnboardingView extends GetView<OnboardingController> {
//   const OnboardingView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return CustomOnboardingScaffold(
//       child: Column(
//         children: [
//           AppAssets.imagesOnboard1.png(),

//           // List data will shown here
//         ],
//       ),
//     );
//   }
// }
