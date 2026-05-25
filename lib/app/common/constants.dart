abstract class Constants {
  static const String baseUrl =
      'https://lokesh-dev.parastechnologies.in/sports-betting/api/v1/';

  static const String profilePhotoPathUrl =
      'https://lokesh-dev.parastechnologies.in/sports-betting/storage/app/public/uploads/profile_pictures/';

  static const timeout = Duration(seconds: 5);
  static const String token = 'authToken';
  static const String fcmToken = 'fcmToken';
  static const String email = 'email';

  /* ------ SUB URL ----- */

  static const String signupUrl = "user/signup";

  static const String verifyOtpUrl = "user/verify/otp";

  static const String createProfileUrl = "user/complete/profile";
}
