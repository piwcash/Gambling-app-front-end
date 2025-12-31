import 'package:capturepro/app/modules/home/bindings/home_binding.dart'
    hide HomeBinding;
import 'package:capturepro/app/modules/home/views/home_view.dart' hide HomeView;
import 'package:get/get.dart';
import 'package:capturepro/app/modules/view_bids/view_bids_view.dart';
import 'package:capturepro/app/modules/view_bids/view_bids_binding.dart';
import 'package:capturepro/app/modules/home/home_view.dart';
import 'package:capturepro/app/modules/home/home_binding.dart';
import 'package:capturepro/app/modules/otp_verification/otp_verification_view.dart';
import 'package:capturepro/app/modules/otp_verification/otp_verification_binding.dart';
import 'package:capturepro/app/modules/reset_password/reset_password_view.dart';
import 'package:capturepro/app/modules/reset_password/reset_password_binding.dart';
import 'package:capturepro/app/modules/forgot_password/forgot_password_view.dart';
import 'package:capturepro/app/modules/forgot_password/forgot_password_binding.dart';
import 'package:capturepro/app/modules/signup/signup_view.dart';
import 'package:capturepro/app/modules/signup/signup_binding.dart';
import 'package:capturepro/app/modules/login/login_view.dart';
import 'package:capturepro/app/modules/login/login_binding.dart';
import 'package:capturepro/app/modules/onboarding/onboarding_view.dart';
import 'package:capturepro/app/modules/onboarding/onboarding_binding.dart';
import 'package:capturepro/app/modules/splash/splash_view.dart';
import 'package:capturepro/app/modules/splash/splash_binding.dart';
part 'app_routes.dart';

abstract class AppPages {
  const AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.VIEW_BIDS,
      page: () => const ViewBidsView(),
      binding: ViewBidsBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.OTP_VERIFICATION,
      page: () => const OtpVerificationView(),
      binding: OtpVerificationBinding(),
    ),
    GetPage(
      name: Routes.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: Routes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),

    GetPage(
      name: Routes.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.ONBOARDING,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
  ];
}
