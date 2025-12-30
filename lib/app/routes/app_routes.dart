part of 'app_pages.dart';

abstract class Routes {
  static const VIEW_BIDS = _Paths.VIEW_BIDS;
  static const OTP_VERIFICATION = _Paths.OTP_VERIFICATION;
  static const RESET_PASSWORD = _Paths.RESET_PASSWORD;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;
  static const SIGNUP = _Paths.SIGNUP;
  static const LOGIN = _Paths.LOGIN;
  static const ONBOARDING = _Paths.ONBOARDING;
  static const SPLASH = _Paths.SPLASH;
  static const HOME = _Paths.HOME;
}

abstract class _Paths {
  static const VIEW_BIDS = '/view_bids';
  static const OTP_VERIFICATION = '/otp_verification';
  static const RESET_PASSWORD = '/reset_password';
  static const FORGOT_PASSWORD = '/forgot_password';
  static const SIGNUP = '/signup';
  static const LOGIN = '/login';
  static const ONBOARDING = '/onboarding';
  static const SPLASH = '/splash';
  static const HOME = '/home';
}
