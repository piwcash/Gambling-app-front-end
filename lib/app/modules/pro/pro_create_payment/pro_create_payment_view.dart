import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/secure_info_banner.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pro_create_payment_controller.dart';

class ProCreatePaymentView extends GetView<ProCreatePaymentController> {
  const ProCreatePaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProCreatePaymentController());
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: ProfileStepAppBar(
        heading: AppStrings.paymentSetup,

        currentStep: 4,
        subtitle: AppStrings.addYourBank,
        title: AppStrings.paymentInformation,
        totalSteps: 5,
        onBack: () {
          Get.back();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              10.verticalSpace,

              SecureInfoBanner(
                title: AppStrings.secureBankConnection,
                description: AppStrings.yourBankingInfo,
              ),
              10.verticalSpace,
              //BANK NAME
              CustomTitleTextfieldWidget(
                controller: controller.bankNameController,
                title: AppStrings.bankName,
                hintText: AppStrings.bankName,
              ),

              //AccountHolder NAME
              CustomTitleTextfieldWidget(
                controller: controller.accountHolderController,
                title: AppStrings.accountHolderName,
                hintText: AppStrings.accountHolderName,
              ),

              //ACCOUNT NUMBER
              CustomTitleTextfieldWidget(
                controller: controller.accountNumberController,
                title: AppStrings.accountNumber,
                hintText: AppStrings.accountNumber,
              ),

              //ROUTING NUMBER
              CustomTitleTextfieldWidget(
                controller: controller.routingNumberController,
                title: AppStrings.routingNumber,
                hintText: AppStrings.routingNumber,
              ),

              //FANACA
              CustomTitleTextfieldWidget(
                controller: controller.fanacaController,
                title: AppStrings.fanaca,
                hintText: AppStrings.selectFanaca,

                suffixIcon: AppAssets.iconsArrowDown.svg(),
                readOnly: true,
              ),

              CustomButton(
                title: AppStrings.nextStep,
                onTap: () {
                  Get.toNamed(Routes.PRO_REVIEW_AND_SUBMIT);
                },
              ),

              30.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
