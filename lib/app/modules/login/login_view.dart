import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_strings.dart';
import 'package:capturepro/app/modules/login/login_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/auth_title_widget.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:capturepro/app/modules/widgets/remember_me_widget.dart';
import 'package:capturepro/app/modules/widgets/social_login_widget.dart';
import 'package:capturepro/app/modules/widgets/title_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = true;

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(LoginController());
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                10.verticalSpace,

                AppAssets.logoHippo.png(height: context.width * .2),

                10.verticalSpace,

                /// TITLE
                AuthTitleWidget(
                  title: "Welcome to Capture Pro",
                  subtitle: AppStrings.heyEnterYourDetails,
                ),

                10.verticalSpace,

                /// EMAIL
                CustomTitleTextfieldWidget(
                  controller: controller.emailTextController,
                  title: AppStrings.emailAddress,
                  hintText: AppStrings.exampleCom,
                ),

                5.verticalSpace,

                /// PASSWORD
                CustomTitleTextfieldWidget(
                  controller: controller.pswdTextController,
                  title: AppStrings.password,
                  hintText: AppStrings.enterPswd,
                ),

                const SizedBox(height: 10),

                /// REMEMBER + FORGOT
                RememberMeWidget(
                  value: rememberMe,
                  onChanged: (val) {
                    setState(() => rememberMe = val ?? false);
                  },
                  onForgot: () {
                    // navigate to forgot password
                  },
                ),

                const SizedBox(height: 20),

                /// SIGN IN BUTTON
                CustomButton(
                  title: AppStrings.signin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  textSize: 18.spMin,
                  textFontWeight: FontWeight.w500,
                ),

                // SizedBox(
                //   width: double.infinity,
                //   height: 48,
                //   child: ElevatedButton(
                //     style: ElevatedButton.styleFrom(
                //       backgroundColor: Colors.amber,
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(12),
                //       ),
                //     ),
                //     onPressed: () {
                //       // sign in logic
                //     },
                //     child: const Text(
                //       "Sign In",
                //       style: TextStyle(
                //         color: Colors.black,
                //         fontWeight: FontWeight.w600,
                //       ),
                //     ),
                //   ),
                // ),
                const SizedBox(height: 20),

                /// OR
                orLoginWithWidget(),

                const SizedBox(height: 16),

                /// SOCIAL
                const SocialLoginWidget(),

                const SizedBox(height: 30),

                /// SIGN UP
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      text: AppStrings.dontHaveAccount,
                      textSize: 16.spMin,
                      fontWeight: FontWeight.w400,
                      color: AppColors.blue1E2939,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                    ),
                    AppText(
                      text: AppStrings.createNow,
                      textSize: 16.spMin,
                      fontWeight: FontWeight.w400,
                      color: AppColors.yellowA65F00,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //OR LOGIN WITH WIDGET
  Widget orLoginWithWidget() {
    return Row(
      children: [
        Expanded(child: Divider(thickness: 1, color: AppColors.greyE5E7EB)),
        20.horizontalSpace,
        AppText(
          text: AppStrings.orLoginWith,
          textSize: 14.spMin,
          fontWeight: FontWeight.w500,
          color: AppColors.grey6A7282,
          fontFamily: AppStrings.fontFamilyUrbanist,
        ),
        20.horizontalSpace,

        Expanded(child: Divider(thickness: 1, color: AppColors.greyE5E7EB)),
      ],
    );
  }
}
