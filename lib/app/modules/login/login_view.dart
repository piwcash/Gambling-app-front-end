import 'package:capturepro/app/modules/widgets/auth_title_widget.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:capturepro/app/modules/widgets/remember_me_widget.dart';
import 'package:capturepro/app/modules/widgets/social_login_widget.dart';
import 'package:flutter/material.dart';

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
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),

                /// LOGO
                // const AppLogoWidget(),
                const SizedBox(height: 20),

                /// TITLE
                const AuthTitleWidget(
                  title: "Welcome to Capture Pro",
                  subtitle:
                      "Hey, Enter your details to sign in to your account",
                ),

                const SizedBox(height: 30),

                /// EMAIL
                CustomTextFieldWidget(
                  hintText: "Email address",
                  controller: emailController,
                ),

                const SizedBox(height: 16),

                /// PASSWORD
                CustomTextFieldWidget(
                  hintText: "Password",
                  controller: passwordController,
                  // isPassword: true,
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
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      // sign in logic
                    },
                    child: const Text(
                      "Sign In",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// OR
                const Text(
                  "Or login with",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 16),

                /// SOCIAL
                const SocialLoginWidget(),

                const SizedBox(height: 30),

                /// SIGN UP
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text("Don't have an account? "),
                    Text(
                      "Create now",
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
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
}
