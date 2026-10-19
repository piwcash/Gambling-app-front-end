import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/all_country.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/modules/auth/agent_profile/agent_profile_controller.dart';

class AgentAddressView extends GetView<AgentProfileController> {
  const AgentAddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 24.h),
          child: Column(
            children: [
              const CommonHeader(title: 'Address'),
              yHeight(32.h),
              Expanded(
                child: Form(
                  key: controller.addressFormKey,
                  child: ListView(
                    children: [
                      _field(
                        'House/Flat number',
                        controller.houseNumberController,
                      ),
                      yHeight(16.h),
                      _field(
                        'Street / Area / Locality',
                        controller.streetController,
                      ),
                      yHeight(16.h),
                      _field('City', controller.cityController, dropdown: true),
                      yHeight(16.h),
                      _field(
                        'State',
                        controller.stateController,
                        dropdown: true,
                      ),
                      yHeight(16.h),
                      CustomTextField(
                        controller: controller.postalCodeController,
                        label: 'Postal Code',
                        hintText: 'Postal Code',
                        showLabel: false,
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 6.h,
                        ),
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.streetAddress,
                      ),
                      yHeight(16.h),
                      _countryField(),
                      yHeight(24.h),
                    ],
                  ),
                ),
              ),
              yHeight(25.h),
              CommonButton(
                title: 'Continue',
                onPressed: controller.submitAddress,
                borderRadius: 10,
                textSize: 14.spMin,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController textController, {
    bool dropdown = false,
  }) {
    return CustomTextField(
      controller: textController,
      label: label,
      hintText: label,
      showLabel: false,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      textInputAction: TextInputAction.next,
      suffixIcon: dropdown
          ? Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.grey929292,
              size: 20.spMin,
            )
          : null,
    );
  }

  Widget _countryField() {
    return CustomTextField(
      controller: controller.addressCountryController,
      label: 'Country',
      hintText: 'Country',
      showLabel: false,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      readOnly: true,
      suffixIcon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: AppColors.grey929292,
        size: 20.spMin,
      ),
      onTap: () async {
        final country = await Get.bottomSheet<String>(
          SafeArea(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              itemCount: AllCountry.countries.length,
              itemBuilder: (context, index) {
                final country = AllCountry.countries[index];
                return ListTile(
                  title: AppText(text: country),
                  onTap: () => Get.back(result: country),
                );
              },
            ),
          ),
          backgroundColor: AppColors.black0D1114,
        );
        if (country != null) controller.addressCountryController.text = country;
      },
    );
  }
}
