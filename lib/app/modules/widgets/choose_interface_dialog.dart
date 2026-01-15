import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/interface_option_card_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChooseInterfaceDialog extends StatelessWidget {
  const ChooseInterfaceDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  text: AppStrings.chooseYourInterface,
                  color: AppColors.blue101828,
                  textSize: 24.spMin,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                ),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(Icons.close, size: 20),
                ),
              ],
            ),
            5.verticalSpace,
            AppText(
              text: AppStrings.chooseYourInterfaceSubtitle,
              color: AppColors.blue4A5565,
              textSize: 16.spMin,
              fontWeight: FontWeight.w400,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),

            20.verticalSpace,

            /// Find a Professional
            InterfaceOptionCard(
              title: AppStrings.findAProfessional,
              subtitle: AppStrings.findAProfessionalDesc,
              buttonText: AppStrings.continueAsCustomer,
              buttonColor: AppColors.purple155DFC,
              buttonTextColor: Colors.white,
              onTap: () {
                Storage.saveValue(Constants.role, Roles.customer.name);

                Navigator.pop(context);
                Get.offAllNamed(Routes.LOGIN);

                // Navigate as customer
              },
            ),

            20.verticalSpace,

            /// Offer Your Services
            InterfaceOptionCard(
              title: AppStrings.offerYourServices,
              subtitle: AppStrings.offerYourServicesDesc,
              buttonText: AppStrings.continueAsPro,
              buttonColor: AppColors.yellowFECA38,
              buttonTextColor: AppColors.black,
              onTap: () {
                Storage.saveValue(Constants.role, Roles.pro.name);

                Navigator.pop(context);
                Get.offAllNamed(Routes.LOGIN);
                // Navigate as pro
              },
            ),
          ],
        ),
      ),
    );
  }
}
