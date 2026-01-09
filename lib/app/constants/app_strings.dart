import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/models/onboard_model.dart';

abstract class AppStrings {
  static const unknownError = 'Unknow error! Please try again after some time.';
  static const connectionTimeout =
      'Connection timeout. Please try again after some time.';
  static const noConnection = 'No connection. Please turn on your internet!';
  static const unauthorize = 'Unauthorize. Please login again!';

  static const String appName = 'Capture Pro';
  static const String fontFamilyRocGrotesk = 'RocGrotesk';
  static const String fontFamilySFPro = 'SFPro';
  static const String fontFamilyUrbanist = 'Urbanist';

  static const String ok = 'Ok';
  static const String error = 'Error';
  static const String noInternet = 'No internet. Please try again later.';
  static const String logOut = 'Log out';
  static const String retry = 'Retry';
  static const String somethingWentWrong = 'Something went wrong.';
  static const String home = 'Home';
  static const emailAddress = 'Email Address';
  static const mobileNumber = 'Mobile Number';
  static const String emailOrMobile = '$emailAddress or $mobileNumber';
  static const String cantBeEmpty = "can't be empty.";
  static const String fieldCantBeEmpty = 'Field $cantBeEmpty';
  static const String numberCantBeEmpty = '$emailOrMobile $cantBeEmpty';
  static const String emailCantBeEmpty = 'Email $cantBeEmpty';
  static const String enterValid = 'Please enter a valid';
  static const String enterValidNumber = '$enterValid $mobileNumber.';
  static const String enterValidEmail = '$enterValid email.';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm $password';
  static const String enterPassword = 'Enter $password';
  static const String passwordCantBeEmpty = '$password $cantBeEmpty';
  static const String passwordValidation =
      '$password must be at least 8 characters long.';
  static const confirmPasswordValidation =
      '$password and Confirm password should be same.';
  static const otpValidation = 'Invalid OTP';
  static const gallery = 'Gallery';
  static const camera = 'Camera';
  static const mobile = 'Mobile';
  static const from = 'From';
  static const to = 'To';
  static const success = 'Success';
  static const getStarted = 'Get Stated';
  static const next = 'Next';
  static const skip = 'Skip';
  static const signin = 'Sign In';
  static const rememberMe = 'Remember me';
  static const chooseYourInterface = 'Choose Your Interface';
  static const chooseYourInterfaceSubtitle =
      'Select how you want to use Capture Pro';

  static const findAProfessional = 'Find a Professional';
  static const findAProfessionalDesc =
      'Post jobs and hire skilled professionals for your projects';
  static const continueAsCustomer = 'Continue as Customer';

  static const offerYourServices = 'Offer Your Services';
  static const offerYourServicesDesc =
      'Find work opportunities and grow your professional business';
  static const continueAsPro = 'Continue as Pro';

  static const welcomeTo = 'Welcome to Capture';
  static const capturePro = ' Pro';
  static const heyEnterYourDetails =
      'Hey, Enter your details to get sign in to\nyour account';
  static const enterPswd = 'Enter password';
  static const exampleCom = 'example@gmail.com';
  static const forgotPswd = 'Forgot Password?';
  static const orLoginWith = 'Or login with';
  static const dontHaveAccount = "Don’t have an account?";
  static const createNow = ' Create now';
  static const letGetStarted = "Let’s get started";
  static const enterDetailsToRegister =
      'Enter your details to register and start\nconnecting with vendors and attendees.';
  static const singUp = 'Sign Up';
  static const alreadyHaveAccount = 'Already have an account? ';
  static const login = 'Login';
  static const submit = 'Submit';
  static const forgotPswd2 = 'Forgot password?';
  static const enterRegisterEmail =
      'Enter your registered email address to\nrecover your password.';
  static const otpVerification = 'OTP Verifications ';
  static const enterTheCodeSent =
      'Enter the code sent to your registered email\nto reset your password.';
  static const didntReceiveOtp = "Didn’t receive OTP? ";
  static const resendOtp = 'Resend OTP';
  static const verify = 'Verify';
  static const createNewPswd = 'Create new password';
  static const yourNewPswdMustBe =
      'Your new password must be unique from\nthose previously used';
  static const requestBooking = 'Request Booking';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';

  static const checkboxValidation = 'Dummy Checkbox Validation Message';

  static final List<OnboardingModel> onboardingList = [
    OnboardingModel(
      title: 'Post Your Job Easily',
      subtitle:
          'Post any home repair or improvement\njob in minutes.\n\nDescribe what you need, set your budget,\nand let the right contractors find you.',
      img: AppAssets.imagesOnboard1,
    ),
    OnboardingModel(
      title: 'Chat & Finalize Details',
      subtitle:
          'Chat directly with contractors to discuss\nrequirements, compare offers, and finalize\nyour agreement—all within the app.',
      img: AppAssets.imagesOnboard2,
    ),
    OnboardingModel(
      title: 'Secure Payments',
      subtitle:
          'Make safe, quick payments for small jobs\nright through the platform.\n\nYour transactions are protected and\ntransparent.',
      img: AppAssets.imagesOnboard3,
    ),
    OnboardingModel(
      title: 'Trusted Professionals',
      subtitle:
          'All contractors are verified and reviewed,\nso you can hire with confidence and peace\nof mind.',
      img: AppAssets.imagesOnboard4,
    ),
  ];
}
