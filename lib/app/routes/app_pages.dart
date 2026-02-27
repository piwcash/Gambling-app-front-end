// import 'package:capturepro/app/modules/home/bindings/home_binding.dart'
//     hide HomeBinding;
// import 'package:capturepro/app/modules/home/views/home_view.dart' hide HomeView;
import 'package:capturepro/app/modules/common_modules/forgot_password/forgot_password_binding.dart';
import 'package:capturepro/app/modules/common_modules/forgot_password/forgot_password_view.dart';
import 'package:capturepro/app/modules/common_modules/login/login_binding.dart';
import 'package:capturepro/app/modules/common_modules/login/login_view.dart';
import 'package:capturepro/app/modules/common_modules/onboarding/onboarding_binding.dart';
import 'package:capturepro/app/modules/common_modules/onboarding/onboarding_view.dart';
import 'package:capturepro/app/modules/common_modules/reset_password/reset_password_binding.dart';
import 'package:capturepro/app/modules/common_modules/reset_password/reset_password_view.dart';
import 'package:capturepro/app/modules/community/community_binding.dart';
import 'package:capturepro/app/modules/community/community_view.dart';
import 'package:capturepro/app/modules/community/community_widgets/spotlight_profile_management.dart';
import 'package:capturepro/app/modules/customer/customer_bids/customer_bids_binding.dart';
import 'package:capturepro/app/modules/customer/customer_bids/customer_bids_view.dart';
import 'package:capturepro/app/modules/customer/customer_bottom_navbar/customer_bottom_navbar_binding.dart';
import 'package:capturepro/app/modules/customer/customer_bottom_navbar/customer_bottom_navbar_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_binding.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_active_job/Customer_Active_job_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_active_job/customer_active_job_binding.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_bathroom_clean_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_describe_space_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_pet_live_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_room_clean_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_select_tasker_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_task_location_view.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_view.dart';
import 'package:capturepro/app/modules/customer/customer_inbox/customer_inbox_binding.dart';
import 'package:capturepro/app/modules/customer/customer_inbox/customer_inbox_widgets/customer_inbox_view.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_more_binding.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_more_view.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_payment/customer_payment_transaction_view.dart';
import 'package:capturepro/app/modules/customer/customer_new_job/customer_job_screen/customer_job_detail_view.dart';
import 'package:capturepro/app/modules/customer/customer_new_job/customer_job_screen/customer_post_success_view.dart';
import 'package:capturepro/app/modules/customer/customer_new_job/customer_job_screen/customer_review_and_submit_view.dart';
import 'package:capturepro/app/modules/customer/customer_new_job/customer_new_job_binding.dart';
import 'package:capturepro/app/modules/customer/customer_new_job/customer_new_job_view.dart';
import 'package:capturepro/app/modules/customer/widgets/filter_screen.dart';
import 'package:capturepro/app/modules/otp_verification/otp_verification_binding.dart';
import 'package:capturepro/app/modules/otp_verification/otp_verification_view.dart';
import 'package:capturepro/app/modules/pro/pro_agreement/pro_agreement_binding.dart';
import 'package:capturepro/app/modules/pro/pro_agreement/pro_agreement_view.dart';
import 'package:capturepro/app/modules/pro/pro_bids/pro_bids_binding.dart';
import 'package:capturepro/app/modules/pro/pro_bids/pro_bids_view.dart';
import 'package:capturepro/app/modules/pro/pro_bottom_navbar/pro_bottom_navbar_binding.dart';
import 'package:capturepro/app/modules/pro/pro_bottom_navbar/pro_bottom_navbar_view.dart';
import 'package:capturepro/app/modules/pro/pro_chat/pro_chat_binding.dart';
import 'package:capturepro/app/modules/pro/pro_chat/pro_chat_widget/pro_chat_view.dart';
import 'package:capturepro/app/modules/pro/pro_complete_profile/pro_complete_profile_binding.dart';
import 'package:capturepro/app/modules/pro/pro_complete_profile/pro_complete_profile_view.dart';
import 'package:capturepro/app/modules/pro/pro_create_business_details/pro_create_business_details_binding.dart';
import 'package:capturepro/app/modules/pro/pro_create_business_details/pro_create_business_details_view.dart';
import 'package:capturepro/app/modules/pro/pro_create_payment/pro_create_payment_binding.dart';
import 'package:capturepro/app/modules/pro/pro_create_payment/pro_create_payment_view.dart';
import 'package:capturepro/app/modules/pro/pro_home/pro_home_binding.dart';
import 'package:capturepro/app/modules/pro/pro_home/pro_home_screen/job_details_view.dart';
import 'package:capturepro/app/modules/pro/pro_license_and_insurance/pro_license_and_insurance_binding.dart';
import 'package:capturepro/app/modules/pro/pro_license_and_insurance/pro_license_and_insurance_view.dart';
import 'package:capturepro/app/modules/pro/pro_notification/pro_notification_binding.dart';
import 'package:capturepro/app/modules/pro/pro_notification/pro_notification_view.dart';
import 'package:capturepro/app/modules/pro/pro_review_and_submit/pro_review_and_submit_binding.dart';
import 'package:capturepro/app/modules/pro/pro_review_and_submit/pro_review_and_submit_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_binding.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_change_passoword_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_contact_us_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_edit_profiles_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_faq_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_payment_transaction_view.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_profile_management.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_view.dart';
import 'package:capturepro/app/modules/pro/pro_signup/pro_signup_binding.dart';
import 'package:capturepro/app/modules/pro/pro_signup/pro_signup_view.dart';
import 'package:capturepro/app/modules/signup/signup_binding.dart';
import 'package:capturepro/app/modules/signup/signup_view.dart';
import 'package:capturepro/app/modules/splash/splash_binding.dart';
import 'package:capturepro/app/modules/splash/splash_view.dart';
import 'package:capturepro/app/modules/view_bids/view_bids_binding.dart';
import 'package:capturepro/app/modules/view_bids/view_bids_view.dart';
import 'package:get/get.dart';
import '../modules/customer/customer_home/customer_home_screen/customer_active_job/customer_active_job_detail_view.dart';
import '../modules/customer/customer_home/customer_home_screen/customer_pros_detail_view.dart';
import '../modules/customer/customer_home/customer_home_screen/customer_sub_category_view.dart';
import '../modules/customer/customer_more/customer_badge/customer_badge_view.dart';
import '../modules/customer/customer_more/customer_profile_management/customer_profile_management.dart';
import '../modules/customer/customer_more/subscription_plan/subscription_plan_view.dart';

part 'app_routes.dart';

abstract class AppPages {
  const AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.CUSTOMER_PAYMENT_TRANSACTION,
      page: () => const CustomerPaymentTransactionView(),
      binding: CustomerMoreBinding(),
    ),
    GetPage(
      name: Routes.SUBSCRIPTION_PLAN,
      page: () => const SubscriptionPlanView(),
      binding: CustomerMoreBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_BADGE,
      page: () => const CustomerBadgeView(),
      binding: CustomerMoreBinding(),
    ),
    GetPage(
      name: Routes.PRO_EDIT_PROFILE,
      page: () => const ProEditProfilesView(),
      binding: ProSettingBinding(),
    ),
    GetPage(
      name: Routes.PRO_PROFILE_MANAGEMENT,
      page: () => const ProProfileManagement(),
      binding: ProSettingBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_PROFILE_MANAGEMENT,
      page: () => const CustomerProfileManagement(),
      binding: CustomerMoreBinding(),
    ),
    GetPage(
      name: Routes.SPOTLIGHT_PROFILE_MANAGEMENT,
      page: () => const SpotlightProfileManagement(),
      binding: CommunityBinding(),
    ),
    GetPage(
      name: Routes.PRO_NOTIFICATION,
      page: () => const ProNotificationView(),
      binding: ProNotificationBinding(),
    ),
    GetPage(
      name: Routes.PRO_CHAT,
      page: () => const ProChatView(),
      binding: ProChatBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_INBOX,
      page: () => const CustomerInboxView(),
      binding: CustomerInboxBinding(),
    ),
    GetPage(name: Routes.FILTER, page: () => const FilterScreen()),
    GetPage(
      name: Routes.PRO_JOB_DETAILS,
      page: () => const JobDetailsView(),
      binding: ProHomeBinding(),
    ),GetPage(
      name: Routes.CUSTOMER_ACTIVE_JOB_DETAILS_VIEW,
      page: () => const CustomerActiveJobDetailView(),
      binding: CustomerActiveJobBinding(),
    ),
    GetPage(
      name: Routes.PRO_CONTACTUS,
      page: () => const ProContactUsView(),
      binding: ProSettingBinding(),
    ),
    GetPage(
      name: Routes.PRO_CHANGE_PASSWORD,
      page: () => const ProChangePassowordView(),
      binding: ProSettingBinding(),
    ),
    GetPage(
      name: Routes.PRO_FAQ,
      page: () => const ProFaqView(),
      binding: ProSettingBinding(),
    ),
    GetPage(
      name: Routes.PAYMENT_TRANSACTION,
      page: () => const ProPaymentTransactionView(),
      binding: ProSettingBinding(),
    ),
    GetPage(
      name: Routes.PRO_AGREEMENT,
      page: () => const ProAgreementView(),
      binding: ProAgreementBinding(),
    ),
    GetPage(
      name: Routes.PRO_BIDS,
      page: () => const ProBidsView(),
      binding: ProBidsBinding(),
    ),
    GetPage(
      name: Routes.PRO_SETTING,
      page: () => const ProSettingView(),
      binding: ProSettingBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_NEW_JOB,
      page: () => const CustomerNewJobView(),
      binding: CustomerNewJobBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_REVIEW_AND_SUBMIT,
      page: () => const CustomerReviewAndSubmitView(),
      binding: CustomerNewJobBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_JOB_DETAIL,
      page: () => const CustomerJobDetailView(),
      binding: CustomerNewJobBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_POST_SUCCESS,
      page: () => const CustomerPostSuccessView(),
      binding: CustomerNewJobBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_MORE,
      page: () => const CustomerMoreView(),
      binding: CustomerMoreBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_ACTIVE_JOB_VIEW,
      page: () => const CustomerActiveJobView(),
      binding: CustomerActiveJobBinding(),
    ),

    GetPage(
      name: Routes.CUSTOMER_BIDS,
      page: () => const CustomerBidsView(),
      binding: CustomerBidsBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_HOME,
      page: () => const CustomerHomeView(),
      binding: CustomerHomeBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_TASK_LOCATION,
      page: () => const CustomerTaskLocationView(),
      binding: CustomerHomeBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_SUB_CATEGORYVIEW,
      page: () => const CustomerSubCategoryView(),
      binding: CustomerHomeBinding(),
    ),

    GetPage(
      name: Routes.CUSTOMER_ROOM_CLEAN_TASK,
      page: () => const CustomerRoomCleanView(),
      binding: CustomerHomeBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_SELECT_TASKER,
      page: () => const CustomerSelectTaskerView(),
      binding: CustomerHomeBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_BATHROOM_CLEAN_TASK,
      page: () => const CustomerBathroomCleanView(),
      binding: CustomerHomeBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_PET_LIVE,
      page: () => const CustomerPetLiveView(),
      binding: CustomerHomeBinding(),
    ),

    GetPage(
      name: Routes.COMMUNITY,
      page: () => CommunityView(),
      binding: CommunityBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_DESCRIBE_SPACE,
      page: () => const CustomerDescribeSpaceView(),
      binding: CustomerHomeBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_PROS_DETAIL,
      page: () => const CustomerProsDetailView(),
      binding: CustomerHomeBinding(),
    ),
    GetPage(
      name: Routes.PRO_BOTTOM_NAVBAR,
      page: () => const ProBottomNavbarView(),
      binding: ProBottomNavbarBinding(),
    ),
    GetPage(
      name: Routes.CUSTOMER_BOTTOM_NAVBAR,
      page: () => const CustomerBottomNavbarView(),
      binding: CustomerBottomNavbarBinding(),
    ),
    GetPage(
      name: Routes.PRO_REVIEW_AND_SUBMIT,
      page: () => const ProReviewAndSubmitView(),
      binding: ProReviewAndSubmitBinding(),
    ),
    GetPage(
      name: Routes.PRO_CREATE_PAYMENT,
      page: () => const ProCreatePaymentView(),
      binding: ProCreatePaymentBinding(),
    ),
    GetPage(
      name: Routes.PRO_LICENSE_AND_INSURANCE,
      page: () => const ProLicenseAndInsuranceView(),
      binding: ProLicenseAndInsuranceBinding(),
    ),
    GetPage(
      name: Routes.PRO_CREATE_BUSINESS_DETAILS,
      page: () => const ProCreateBusinessDetailsView(),
      binding: ProCreateBusinessDetailsBinding(),
    ),
    GetPage(
      name: Routes.PRO_COMPLETE_PROFILE,
      page: () => const ProCompleteProfileView(),
      binding: ProCompleteProfileBinding(),
    ),
    GetPage(
      name: Routes.PRO_SIGNUP,
      page: () => const ProSignupView(),
      binding: ProSignupBinding(),
    ),
    GetPage(
      name: Routes.VIEW_BIDS,
      page: () => const ViewBidsView(),
      binding: ViewBidsBinding(),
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
  ];
}
