part of 'app_pages.dart';

abstract class Routes {
  static const SUBSCRIPTION_PLAN = _Paths.SUBSCRIPTION_PLAN;
  static const CUSTOMER_BADGE = _Paths.CUSTOMER_BADGE;
  static const PRO_NOTIFICATION = _Paths.PRO_NOTIFICATION;
  static const PRO_CHAT = _Paths.PRO_CHAT;
  // static const CUSTOMER_CHAT = _Paths.CUSTOMER_CHAT;
  static const CUSTOMER_INBOX = _Paths.CUSTOMER_INBOX;
  static const PRO_AGREEMENT = _Paths.PRO_AGREEMENT;
  static const CUSTOMER_AGREEMENT_DETAIL_VIEW =
      _Paths.CUSTOMER_AGREEMENT_DETAIL_VIEW;
  static const CUSTOMER_AGREEMENT = _Paths.CUSTOMER_AGREEMENT;
  static const PRO_BIDS = _Paths.PRO_BIDS;
  static const PRO_SETTING = _Paths.PRO_SETTING;
  static const SETTINGPRO = _Paths.SETTINGPRO;
  static const CUSTOMER_NEW_JOB_COMBINED_VIEW =
      _Paths.CUSTOMER_NEW_JOB_COMBINED_VIEW;
  static const CUSTOMER_PAYMENT_TRANSACTION =
      _Paths.CUSTOMER_PAYMENT_TRANSACTION;

  static const CUSTOMER_MORE = _Paths.CUSTOMER_MORE;
  // static const CUSTOMER_INBOX = _Paths.CUSTOMER_INBOX;
  static const CUSTOMER_ACTIVE_JOB_VIEW = _Paths.CUSTOMER_ACTIVE_JOB_VIEW;
  static const CUSTOMER_CATEGORY_VIEW = _Paths.CUSTOMER_CATEGORY_VIEW;
  static const CUSTOMER_BIDS = _Paths.CUSTOMER_BIDS;
  static const CUSTOMER_HOME = _Paths.CUSTOMER_HOME;
  static const PRO_BOTTOM_NAVBAR = _Paths.PRO_BOTTOM_NAVBAR;
  static const CUSTOMER_BOTTOM_NAVBAR = _Paths.CUSTOMER_BOTTOM_NAVBAR;
  static const PRO_REVIEW_AND_SUBMIT = _Paths.PRO_REVIEW_AND_SUBMIT;
  static const PRO_CREATE_PAYMENT = _Paths.PRO_CREATE_PAYMENT;
  static const PRO_LICENSE_AND_INSURANCE = _Paths.PRO_LICENSE_AND_INSURANCE;
  static const PRO_CREATE_BUSINESS_DETAILS = _Paths.PRO_CREATE_BUSINESS_DETAILS;
  static const PRO_COMPLETE_PROFILE = _Paths.PRO_COMPLETE_PROFILE;
  static const PRO_SIGNUP = _Paths.PRO_SIGNUP;
  static const VIEW_BIDS = _Paths.VIEW_BIDS;
  static const OTP_VERIFICATION = _Paths.OTP_VERIFICATION;
  static const RESET_PASSWORD = _Paths.RESET_PASSWORD;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;
  static const SIGNUP = _Paths.SIGNUP;
  static const LOGIN = _Paths.LOGIN;
  static const ONBOARDING = _Paths.ONBOARDING;
  static const SPLASH = _Paths.SPLASH;
  static const HOME = _Paths.HOME;
  static const PAYMENT_TRANSACTION = _Paths.PAYMENT_TRANSACTION;
  static const PRO_FAQ = _Paths.PRO_FAQ;
  static const PRO_CHANGE_PASSWORD = _Paths.PRO_CHANGE_PASSWORD;
  static const PRO_CONTACTUS = _Paths.PRO_CONTACTUS;
  static const PRO_JOB_DETAILS = _Paths.PRO_JOB_DETAILS;
  static const CUSTOMER_ACTIVE_JOB_DETAILS_VIEW =
      _Paths.CUSTOMER_ACTIVE_JOB_DETAILS_VIEW;
  static const FILTER = _Paths.FILTER;
  static const PRO_PROFILE_MANAGEMENT = _Paths.PRO_PROFILE_MANAGEMENT;
  static const CUSTOMER_PROFILE_MANAGEMENT = _Paths.CUSTOMER_PROFILE_MANAGEMENT;
  static const SPOTLIGHT_PROFILE_MANAGEMENT =
      _Paths.SPOTLIGHT_PROFILE_MANAGEMENT;
  static const PRO_EDIT_PROFILE = _Paths.PRO_EDIT_PROFILE;
  static const CUSTOMER_POST_SUCCESS = _Paths.CUSTOMER_POST_SUCCESS;
  static const CUSTOMER_TASK_LOCATION = _Paths.CUSTOMER_TASK_LOCATION;
  static const CUSTOMER_ROOM_CLEAN_TASK = _Paths.CUSTOMER_ROOM_CLEAN_TASK;
  static const CUSTOMER_BATHROOM_CLEAN_TASK =
      _Paths.CUSTOMER_BATHROOM_CLEAN_TASK;
  static const CUSTOMER_DESCRIBE_SPACE = _Paths.CUSTOMER_DESCRIBE_SPACE;
  static const CUSTOMER_PET_LIVE = _Paths.CUSTOMER_PET_LIVE;
  static const CUSTOMER_SELECT_TASKER = _Paths.CUSTOMER_SELECT_TASKER;
  static const COMMUNITY = _Paths.COMMUNITY;
  static const PRO_COMMUNITY = _Paths.PRO_COMMUNITY;
  static const CUSTOMER_PROS_DETAIL = _Paths.CUSTOMER_PROS_DETAIL;
  static const CUSTOMER_SUB_CATEGORYVIEW = _Paths.CUSTOMER_SUB_CATEGORYVIEW;
  static const PRO_ACCETP_BIT_LIST = _Paths.PRO_ACCETP_BIT_LIST;
  static const CUSTOMER_VIEW_BID = _Paths.CUSTOMER_VIEW_BID;
  static const CUSTOMER_QUOTES_LIST = _Paths.CUSTOMER_QUOTES_LIST;
  static const PRO_AGREEMENT_LISTING = _Paths.PRO_AGREEMENT_LISTING;

  static const PRO_POST_DETAIL_VIEW = _Paths.PRO_POST_DETAIL_VIEW;
  static const COMMUNITY_POST_DETAIL_VIEW = _Paths.COMMUNITY_POST_DETAIL_VIEW;
}

abstract class _Paths {
  static const SUBSCRIPTION_PLAN = '/subscription_plan';
  static const CUSTOMER_BADGE = '/customer_badge';
  static const PRO_NOTIFICATION = '/pro_notification';
  static const PRO_CHAT = '/pro_chat';
  // static const CUSTOMER_CHAT = '/customer_inbox';
  static const CUSTOMER_INBOX = '/customer_inbox_view';
  static const PRO_AGREEMENT = '/pro_agreement';
  static const CUSTOMER_AGREEMENT_DETAIL_VIEW =
      '/customer_agreement_detail_view';
  static const CUSTOMER_AGREEMENT = '/customer_agreement';
  static const PRO_BIDS = '/pro_bids';
  static const PRO_SETTING = '/pro_setting';
  static const SETTINGPRO = '/settingpro';
  static const CUSTOMER_NEW_JOB_COMBINED_VIEW =
      '/customer_new_job_combined_view';
  static const CUSTOMER_MORE = '/customer_more';
  // static const CUSTOMER_INBOX = '/customer_inbox';
  static const CUSTOMER_ACTIVE_JOB_VIEW = '/customer_active_job_view';
  static const CUSTOMER_CATEGORY_VIEW = '/customer_category_view';
  static const CUSTOMER_BIDS = '/customer_bids';
  static const CUSTOMER_HOME = '/customer_home';
  static const PRO_BOTTOM_NAVBAR = '/pro_bottom_navbar';
  static const CUSTOMER_BOTTOM_NAVBAR = '/customer_bottom_navbar';
  static const PRO_REVIEW_AND_SUBMIT = '/pro_review_and_submit';
  static const PRO_CREATE_PAYMENT = '/pro_create_payment';
  static const PRO_LICENSE_AND_INSURANCE = '/pro_license_and_insurance';
  static const PRO_CREATE_BUSINESS_DETAILS = '/pro_create_business_details';
  static const PRO_COMPLETE_PROFILE = '/pro_complete_profile';
  static const PRO_SIGNUP = '/pro_signup';
  static const VIEW_BIDS = '/view_bids';
  static const OTP_VERIFICATION = '/otp_verification';
  static const RESET_PASSWORD = '/reset_password';
  static const FORGOT_PASSWORD = '/forgot_password';
  static const SIGNUP = '/signup';
  static const LOGIN = '/login';
  static const ONBOARDING = '/onboarding';
  static const SPLASH = '/splash';
  static const HOME = '/home';
  static const PAYMENT_TRANSACTION = '/payment_transaction';
  static const PRO_FAQ = '/pro_faq';
  static const PRO_CHANGE_PASSWORD = '/pro_change_password';
  static const PRO_CONTACTUS = "/pro_contactus";
  static const PRO_JOB_DETAILS = '/pro_job_detail';
  static const CUSTOMER_ACTIVE_JOB_DETAILS_VIEW =
      '/customer_active_job_detail_view';
  static const FILTER = "/filter";
  static const PRO_PROFILE_MANAGEMENT = "/pro_profile_management";
  static const CUSTOMER_PROFILE_MANAGEMENT = "/customer_profile_management";
  static const SPOTLIGHT_PROFILE_MANAGEMENT = "/spotlight_profile_management";
  static const PRO_EDIT_PROFILE = "/pro_edit_profile";
  static const CUSTOMER_PAYMENT_TRANSACTION = "/customer_payment";
  static const CUSTOMER_POST_SUCCESS = "/customer_post_success";
  static const CUSTOMER_TASK_LOCATION = "/cusomer_task_location";
  static const CUSTOMER_ROOM_CLEAN_TASK = "/customer_room_clean_task";
  static const CUSTOMER_BATHROOM_CLEAN_TASK = "/customer_bathroom_clean_task";
  static const CUSTOMER_DESCRIBE_SPACE = "/customer_describe_spaces";
  static const CUSTOMER_PET_LIVE = "/cutomer_pet_live";
  static const CUSTOMER_SELECT_TASKER = "/customer_select_tasker";
  static const PRO_COMMUNITY = "/pro_community";
  static const COMMUNITY = "/community";
  static const CUSTOMER_PROS_DETAIL = "/customer_pros_detial";
  static const CUSTOMER_SUB_CATEGORYVIEW = "/customer_sub_category_view";
  static const PRO_ACCETP_BIT_LIST = "/PRO_ACCETP_BID_LISTING";
  static const CUSTOMER_VIEW_BID = "/CUSTOMER_VIEW_BID";
  static const CUSTOMER_QUOTES_LIST = "/CUSTOMER_QUOTES_LIST";
  static const PRO_AGREEMENT_LISTING = "/pro_agreement_listing";
  static const PRO_POST_DETAIL_VIEW = "/pro_post_detail_view";
  static const COMMUNITY_POST_DETAIL_VIEW = "/community_post_detail_view";
}
