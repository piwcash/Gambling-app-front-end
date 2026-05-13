abstract class Constants {
  static const String baseUrl =
      'https://ankush-dev.parastechnologies.in/capturepro/';

  static const String socketUrl =
      'https://ankush-dev.parastechnologies.in:8082';

  static const String profilePhotoPathUrl =
      '${baseUrl}storage/app/public/uploads/profilePictures';

  static const String profileFilePathUrl =
      '${baseUrl}storage/app/public/uploads/files';

  static const String profileDocumentPathUrl =
      '${baseUrl}storage/app/public/uploads/documents';

  static const String categoryPathUrl = '${baseUrl}public/assets/images/';

  static const timeout = Duration(seconds: 5);
  static const String token = 'authToken';
  static const String fcmToken = 'fcmToken';
  static const String email = 'email';

  static const String dummyImageUrl =
      'https://i.picsum.photos/id/1084/536/354.jpg';

  static const String customer = 'customer';
  static const String pro = 'pro';
  static const String role = 'role';

  /* ------ SUB URL ----- */

  static const String signupUrl = "api/signup";

  static const String loginUrl = "api/login";

  static const String socialLoginUrl = "api/social-login";

  static const String contactUsUrl = "api/contactUs";

  static const String changePasswordUrl = "api/changePassword";

  static const String logoutUrl = "api/logout";

  static const String getProfileUrl = "api/getProfile";

  static const String forgetPasswordUrl = "api/forgotPassword";

  static const String otpVerifyUrl = "api/otpVerify";

  static const String resetPasswordUrl = "api/resetPassword";

  static const String updateProfileUrl = "api/updateProfile";

  static const String uploadLicenseUrl = "api/uploadLicense";

  static const String addBankUrl = "api/addBank";

  static const String getCategoryUrl = "api/getCategories";

  static const String subCategoryUrl = "api/getSubcategories";

  static const String addFileUrl = "api/addFiles";

  static const String addBidUrl = "api/provider/add/bid";

  static const String availableJobUrl = "api/provider/available/jobs";

  static const String jobDetailUrl = "api/provider/job/details";

  static const String createProjectUrl = "api/user/createProject";

  static const String userGetBidUrl = "api/user/get/bids";

  static const String changeBidStatusUrl = "api/user/change/bid/status";

  static const String getActiveJobsUrl = "api/user/active/jobs";

  static const String getCustomerJobDetailsUrl = "api/user/jobDetails";

  static const String proMyJobListingUrl = "api/provider/my/jobs";

  static const String getRoomChatUrl = "api/getRoomChat";

  static const String proAgreementListUrl = "api/provider/agreement/lists";

  static const String proAgreementDetailUrl = "api/provider/agreement/details";

  static const String proAcceptAgreementUrl = "api/provider/agreements/action";

  static const String generateAgreementUrl = "api/user/generate/agreement";

  static const String acceptBidUrl = "api/user/accepted/bids";

  static const String customerAgreementDetailUrl = "api/user/agreement/details";

  static const String notificationListUrl = "api/notifications/list";

  static const String readNotification = "api/read/notifications";

  static const String getRecentJobViewUrl = "api/user/recent/profile/view";

  static const String addProfileViewUrl = "api/user/add/profile/view";

  static const String deleteProfileViewUrl = "api/user/delete/profile/view";

  static const String proBusinessDetailUrl =
      "api/user/business/profile/details";

  static const String addPortfolioUrl = "api/addPortfolio";

  static const String setupIntentUrl = "api/user/create/setup/intent";

  static const String createPaymentIntentUrl = "api/user/create/payment/intent";

  static const String cartListingUrl = "api/user/card/list";

  static const String deleteCardUrl = "api/user/delete/card";

  static const String paymentTrackingUrl = "api/provider/payments/tracking";

  static const String setDefaultCardUrl = "api/user/set/default/card";

  static const String paymentTransactionUrl = "api/user/payments/transactions";

  static const String addCommunityPostUrl = "api/provider/add/community/post";

  static const String deleteCommunityPost =
      "api/provider/delete/community/post";

  static const String proPostListUrl = "api/provider/get/community/post";

  static const String customerPostListUrl = "api/user/get/community/post";

  static const String communityPostDetailUrl =
      "api/user/community/post/details";

  static const String proCommunityPostDetailUrl =
      "api/provider/community/post/details";

  static const String addQuestionUrl = "api/add/question";

  static const String deleteQuestionUrl = "api/delete/question";

  static const String editQuestionUrl = "api/edit/question";

  static const String questionListingUrl = "api/get/question";

  static const String proEditCommunityPostUrl =
      "api/provider/edit/community/post";

  static const String postLikeUrl = "api/like/post";

  static const String postUnLikeUrl = "api/unlike/post";

  static const String likeQuestionPostUrl = "api/like/question";

  static const String unLikeQuestionPostUrl = "api/unlike/question";

  static const String addAnswerUrl = "api/add/answer";

  static const String proSpotlightUrl = "api/provider/spotlight";
}
