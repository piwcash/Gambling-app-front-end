import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/pro_profile_step_appbar_widget.dart';
import 'package:capturepro/app/modules/widgets/secure_info_banner.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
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
        title: AppStrings.paymentInformation,
        subtitle: AppStrings.addYourBank,
        totalSteps: 5,
        onBack: () {
          Get.back();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Form(
            key: controller.createPaymentKey,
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
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Account holder name is required";
                    }
                    return null;
                  },
                ),

                //ACCOUNT NUMBER
                CustomTitleTextfieldWidget(
                  controller: controller.accountNumberController,
                  title: AppStrings.accountNumber,
                  hintText: AppStrings.accountNumber,
                  maxLength: 12,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Account number is required";
                    }
                    if (value.trim().length != 12) {
                      return "Account number must be 12 digits";
                    }
                    return null;
                  },
                ),

                //ROUTING NUMBER
                CustomTitleTextfieldWidget(
                  controller: controller.routingNumberController,
                  title: AppStrings.routingNumber,
                  maxLength: 9,
                  hintText: AppStrings.routingNumber,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Routing number is required";
                    }
                    if (value.trim().length != 9) {
                      return "Routing number must be 6 digits";
                    }
                    return null;
                  },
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
                    if (controller.createPaymentValid()) {
                      controller.createPaymentCall();
                    }
                    // Get.toNamed(Routes.PRO_REVIEW_AND_SUBMIT);
                  },
                ),

                30.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
