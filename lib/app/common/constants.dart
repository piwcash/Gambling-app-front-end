abstract class Constants {
  static const String baseUrl =
      'https://lokesh-dev.parastechnologies.in/sports-betting/api/v1/';

  static const String profilePhotoPathUrl =
      'https://lokesh-dev.parastechnologies.in/sports-betting/storage/app/public/uploads/profile_pictures/';

  static const String aboutUsUrl =
      "https://lokesh-dev.parastechnologies.in/sports-betting/about-us";

  static const String privacyPolictyUrl =
      "https://lokesh-dev.parastechnologies.in/sports-betting/privacy-policy";

  static const String termsAndConditionUrl =
      "https://lokesh-dev.parastechnologies.in/sports-betting/terms-condtions";

  static const timeout = Duration(seconds: 15);
  static const String token = 'authToken';
  static const String fcmToken = 'fcmToken';
  static const String email = 'email';
  static const String phoneNumber = 'phoneNumber';
  static const String userName = 'userName';
  static const String stripePublishableKey =
      'pk_test_51ToBN6BykPo8cFCOcuWvDGtHjJFEcGSaxNuz8qj4KTFAMn5GIeDzqYBBZsQDsnyFbi1LXNzLdym5SeklsMcpRRF900SIYxsBmS';

  /* ------ SUB URL ----- */

  static const String signupUrl = "user/signup";

  static const String verifyOtpUrl = "user/verify/otp";

  static const String createProfileUrl = "user/complete/profile";

  static const String socialLoginUrl = "user/social/login";

  static const String changePasswordUrl = "user/change/password";

  static const String forgotPasswordUrl = "user/forgot/password";

  static const String resetPasswordUrl = "user/reset/password";

  static const String loginUrl = "user/login";

  static const String logoutUrl = "user/logout";

  static const String updateProfileUrl = "user/update/profile";

  static const String contactUsUrl = "user/contact/us";

  static const String fetchProfileUrl = "user/self/profile";

  static const String sportLeagueUrl = "sport/league";

  static const String sportFixturesUrl = "sport/fixtures";

  static const String fixtureDetailUrl = "sport/fixture/details";

  static const String lineUpUrl = "sport/fixture/lineups";

  static const String standingUrl = "sport/fixture/standings";

  static const String statisticUrl = "sport/fixture/statistics";

  static const String overViewUrl = "sport/fixture/overview";

  static const String favoriteAddUrl = "user/teams/favorite/add";

  static const String favouriteListUrl = "user/teams/favorite/list";

  static const String removeFavouriteUrl = "user/teams/favorite/remove";

  static const String searchTeamUrl = "sport/search/league";

  static const String playerListUrl = "sport/fixture/playing-players";

  static const String votePlayerUrl = "sport/make/vote";

  static const String playerDetailUrl = "sport/player/vote/detail";

  static const String leaderboardUrl = "sport/fixture/leaderboard";

  static const String notificationListUrl = "user/notifications";

  static const String teamVoteUrl = "sport/make/team/vote";

  static const String purchaseTokenUrl = "sport/tokens/purchase";

  static const String confirmTokenPurchaseUrl = "sport/tokens/purchase/confirm";

  static const String addCardUrl = "user/cards";

  static const String transactionUrl = "user/transactions";

  static const String withdrawalUrl = "user/withdraw/tokens";

  static const String payWithSaveCarUrl = "sport/tokens/purchase/saved-card";

  static const String oddWinningPercentageUrl = "sport/fixture/team-odds";

  static const String playerSquadUrl = "sport/fixture/squad";

  static const String versusRequestUrl = "versus/request";

  static String respondToVersusUrl(int id) => "versus/$id/respond";

  static String chooseVersusTeamUrl(int id) => "versus/$id/choose-team";

  static const String joinJackpotUrl = "sport/jackpot/join";

  static const String incomingVerseRequestUrl = "versus/incoming";

  static const String versusMineUrl = "versus/mine";

  static const String showVersusMatchDetailUrl = "versus";

  static const String jackpotListUrl = "sport/jackpots";

  static const String jackpotListDetailUrl = "sport/jackpot/details";

  static const String agentCreateProfileUrl = "agent/complete/profile";

  static const String agentAddressUrl = "agent/address";

  static const String agentGovermentDocUrl = "agent/document";

  static const String addNotesUrl = "agent/notes";
}
