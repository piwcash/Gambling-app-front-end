import 'package:sportbetting/app/modules/match_detail/match_widget/betting_match_confirm_view.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/versus_detail_view.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/modules/auth/agent_profile/agent_profile_view.dart';
import 'package:sportbetting/app/modules/auth/agent_profile/agent_profile_binding.dart';
import 'package:sportbetting/app/modules/select_interface/select_interface_view.dart';
import 'package:sportbetting/app/modules/select_interface/select_interface_binding.dart';
import 'package:sportbetting/app/modules/jackpot_listing/jackpot_list_detail_view.dart';
import 'package:sportbetting/app/modules/jackpot_listing/jackpot_listing_view.dart';
import 'package:sportbetting/app/modules/jackpot_listing/jackpot_listing_binding.dart';
import 'package:sportbetting/app/modules/match_detail/match_widget/verse_request_successfully.dart';
import 'package:sportbetting/app/modules/auth/auth_signup/auth_signup_binding.dart';
import 'package:sportbetting/app/modules/auth/auth_signup/auth_signup_view.dart';
import 'package:sportbetting/app/modules/auth/forgot_password/forgot_binding.dart';
import 'package:sportbetting/app/modules/auth/forgot_password/forgot_password_view.dart';
import 'package:sportbetting/app/modules/auth/forgot_password/passwrod_change_success_view.dart';
import 'package:sportbetting/app/modules/auth/forgot_password/update_password_view.dart';
import 'package:sportbetting/app/modules/auth/onboarding/onboarding_binding.dart';
import 'package:sportbetting/app/modules/auth/onboarding/onboarding_view.dart';
import 'package:sportbetting/app/modules/auth/forgot_password/verification_code_view.dart';
import 'package:sportbetting/app/modules/auth/top_up/top_up_binding.dart';
import 'package:sportbetting/app/modules/auth/top_up/top_up_payment_method_view.dart';
import 'package:sportbetting/app/modules/auth/top_up/top_up_view.dart';
import 'package:sportbetting/app/modules/dashboard/dashboard_binding.dart';
import 'package:sportbetting/app/modules/dashboard/dashboard_view.dart';
import 'package:sportbetting/app/modules/favourites/favourites_binding.dart';
import 'package:sportbetting/app/modules/favourites/favourites_view.dart';
import 'package:sportbetting/app/modules/home/home_binding.dart';
import 'package:sportbetting/app/modules/home/home_view.dart';
import 'package:sportbetting/app/modules/home/note_view.dart';
import 'package:sportbetting/app/modules/home/recent_transaction_view.dart';
import 'package:sportbetting/app/modules/home/wallet_view.dart';
import 'package:sportbetting/app/modules/home/withdrawal_success_view.dart';
import 'package:sportbetting/app/modules/home/withdrawal_view.dart';
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_binding.dart';
import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_view.dart';
import 'package:sportbetting/app/modules/more/payment_method/add_new_card_view.dart';
import 'package:sportbetting/app/modules/more/payment_method/payment_method_binding.dart';
import 'package:sportbetting/app/modules/more/payment_method/payment_success_view.dart';
import 'package:sportbetting/app/modules/more/payment_method/vote_balance_view.dart';
import 'package:sportbetting/app/modules/more/screen/more_binding.dart';
import 'package:sportbetting/app/modules/more/screen/more_view.dart';
import 'package:sportbetting/app/modules/more/widget/about_us.dart';
import 'package:sportbetting/app/modules/more/widget/change_email.dart';
import 'package:sportbetting/app/modules/more/widget/change_password.dart';
import 'package:sportbetting/app/modules/more/widget/change_phone_number.dart';
import 'package:sportbetting/app/modules/more/widget/contact_us.dart';
import 'package:sportbetting/app/modules/more/widget/edit_profile.dart';
import 'package:sportbetting/app/modules/more/widget/notification.dart';
import 'package:sportbetting/app/modules/more/widget/privacy_policy.dart';
import 'package:sportbetting/app/modules/more/widget/term_and_condition.dart';
import 'package:sportbetting/app/modules/search/search_binding.dart';
import 'package:sportbetting/app/modules/search/search_view.dart';
import 'package:sportbetting/app/modules/vote_best_player/vote_widget/see_vote_player_widget.dart';
import 'package:sportbetting/app/modules/vote_best_player/vote_widget/vote_confirm_widget.dart';
import 'package:sportbetting/app/modules/vote_best_player/vote_widget/vote_successfully_widget.dart';
import '../modules/auth/auth_login/auth_login_binding.dart';
import '../modules/auth/auth_login/auth_login_view.dart';
import '../modules/auth/create_profile/create_profile_binding.dart';
import '../modules/auth/agent_profile/agent_address.dart';
import '../modules/auth/agent_profile/goverment_document_view.dart';
import '../modules/auth/create_profile/create_profile_view.dart';
import '../modules/auth/create_profile/stripe_onboarding_view.dart';
import '../modules/auth/otp_verify/otp_verify_binding.dart';
import '../modules/auth/otp_verify/otp_verify_view.dart';
import '../modules/auth/your_favourite/your_favourite_binding.dart';
import '../modules/auth/your_favourite/your_favourite_view.dart';
import '../modules/auth/your_favourite/your_favourites_list_view.dart';
import '../modules/more/payment_method/payment_method_view.dart';
import '../modules/vote_best_player/vote_screen/vote_best_player_binding.dart';
import '../modules/vote_best_player/vote_screen/vote_best_player_view.dart';
import '../modules/match_detail/match_widget/player_learder_board_widget.dart';
part 'app_routes.dart';

abstract class AppPages {
  const AppPages._();

  static const INITIAL = Routes.ONBOARDING;

  static final routes = [
    GetPage(
      name: Routes.AGENT_PROFILE,
      page: () => const AgentProfileView(),
      binding: AgentProfileBinding(),
    ),
    GetPage(
      name: Routes.SELECT_INTERFACE,
      page: () => const SelectInterfaceView(),
      binding: SelectInterfaceBinding(),
    ),
    GetPage(
      name: Routes.JACKPOT_DETAILS,
      page: () => const JackpotDetailsScreen(),
      binding: JackpotListingBinding(),
    ),
    GetPage(
      name: Routes.JACKPOT_LISTING,
      page: () => const JackpotListingView(),
      binding: JackpotListingBinding(),
    ),
    GetPage(
      name: Routes.TOP_UP_PAYMENT,
      page: () => const TopUpPaymentMethodView(),
      binding: TopUpBinding(),
    ),
    GetPage(
      name: Routes.TOP_UP,
      page: () => const TopUpView(),
      binding: TopUpBinding(),
    ),
    GetPage(
      name: Routes.CONTACT_US,
      page: () => const ContactUs(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.TERM_CONDITION,
      page: () => const TermAndCondition(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.ABOUT_US,
      page: () => const AboutUs(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.PRIVACY_POLICY,
      page: () => const PrivacyPolicy(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.EDIT_PROFILE,
      page: () => const EditProfile(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.PAYMENT_SUCCESS,
      page: () => PaymentSuccessView(),
      binding: PaymentMethodBinding(),
    ),
    GetPage(
      name: Routes.VOTE_BALANCE,
      page: () => const VoteBalanceView(),
      binding: PaymentMethodBinding(),
    ),
    GetPage(
      name: Routes.ADD_NEW_CARD,
      page: () => const AddNewCardView(),
      binding: PaymentMethodBinding(),
    ),
    GetPage(
      name: Routes.PAYMENT_METHOD,
      page: () => const PaymentMethodView(),
      binding: PaymentMethodBinding(),
    ),
    GetPage(
      name: Routes.NOTIFICATIONS,
      page: () => const NotificationView(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.CHANGE_EMAIL,
      page: () => const ChangeEmail(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.CHANGE_PHONE_NUMBER,
      page: () => const ChangePhoneNumber(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.CHANGE_PASSWORD,
      page: () => const ChangePassword(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.LEADERBOARD,
      page: () => PlayerLearderBoardWidget(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.BETTING_MATCH_CONFIRM,
      page: () => const BettingMatchConfirmView(),
    ),
    GetPage(
      name: Routes.VERSUS_DETAIL,
      page: () {
        final arguments = Get.arguments;
        final data = arguments is Map ? arguments : const {};
        return VersusDetailView(
          opponentName: data['opponentName']?.toString() ?? 'Unknown player',
          betAmount: int.tryParse(data['betAmount']?.toString() ?? ''),
          profilePhoto: data['profilePhoto']?.toString(),
        );
      },
    ),
    GetPage(
      name: Routes.VERSUS_REQUEST_SUCCESS,
      page: () {
        final arguments = Get.arguments;
        return VerseRequestSuccessfully(
          opponentPhone: arguments is Map
              ? arguments['opponentPhone']?.toString() ?? ''
              : '',
        );
      },
    ),
    GetPage(
      name: Routes.VOTE_SUCCESS,
      page: () => const VoteSuccessfullyWidget(),
      binding: VoteBestPlayerBinding(),
    ),
    GetPage(
      name: Routes.VOTE_CONFIRM,
      page: () => const VoteConfirmWidget(),
      binding: VoteBestPlayerBinding(),
    ),
    GetPage(
      name: Routes.SEE_VOTE_PLAYER,
      page: () => const SeeVotePlayerWidget(),
      binding: VoteBestPlayerBinding(),
    ),
    GetPage(
      name: Routes.VOTE_BEST_PLAYER,
      page: () => const VoteBestPlayerView(),
      binding: VoteBestPlayerBinding(),
    ),
    GetPage(
      name: Routes.MATCH_DETAIL,
      page: () => const MatchDetailView(),
      binding: MatchDetailBinding(),
    ),
    GetPage(
      name: Routes.WALLET,
      page: () => const WalletView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: Routes.WITHDRAWALSUCCESS,
      page: () => const WithdrawalSuccessView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.RECENT_TRANSACTION,
      page: () => const RecentTransactionView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(name: Routes.NOTES, page: () => const NoteView()),
    GetPage(
      name: Routes.Withdrawal,
      page: () => const WithdrawalView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.MORE,
      page: () => const MoreView(),
      binding: MoreBinding(),
    ),
    GetPage(
      name: Routes.FAVOURITES,
      page: () => const FavouritesView(),
      binding: FavouritesBinding(),
    ),
    GetPage(
      name: Routes.SEARCH,
      page: () => const SearchView(),
      binding: SearchBinding(),
    ),
    GetPage(
      name: Routes.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.YOUR_FAVOURITE,
      page: () => YourFavouriteView(),
      binding: YourFavouriteBinding(),
    ),
    GetPage(
      name: Routes.YOUR_FAVOURITES_LIST,
      page: () => YourFavouritesListView(),
      binding: YourFavouriteBinding(),
    ),
    GetPage(
      name: Routes.STRIPE_ONBOARDING,
      page: () => const StripeOnboardingView(),
    ),
    GetPage(
      name: Routes.UPDATE_PASSWORD,
      page: () => UpdatePasswordView(),
      binding: ForgotBinding(),
    ),
    GetPage(
      name: Routes.PASSWORD_CHANGE_SUCCESS,
      page: () => PasswrodChangeSuccessView(),
      binding: ForgotBinding(),
    ),
    GetPage(
      name: Routes.VERIFICATIONCODE,
      page: () => VerificationCodeView(),
      binding: ForgotBinding(),
    ),
    GetPage(
      name: Routes.FORGOT,
      page: () => ForgotPasswordView(),
      binding: ForgotBinding(),
    ),
    GetPage(
      name: Routes.OTP_VERIFY,
      page: () => OtpVerifyView(),
      binding: OtpVerifyBinding(),
    ),
    GetPage(
      name: Routes.CREATE_PROFILE,
      page: () => CreateProfileView(),
      binding: CreateProfileBinding(),
    ),
    GetPage(
      name: Routes.GOVERNMENT_DOCUMENT,
      page: () => const GovermentDocumentView(),
    ),
    GetPage(
      name: Routes.AGENT_ADDRESS,
      page: () => const AgentAddressView(),
      binding: CreateProfileBinding(),
    ),
    GetPage(
      name: Routes.AUTH_SIGNUP,
      page: () => AuthSignupView(),
      binding: AuthSignupBinding(),
    ),
    GetPage(
      name: Routes.AUTH_LOGIN,
      page: () => AuthLoginView(),
      binding: AuthLoginBinding(),
    ),
    GetPage(
      name: Routes.ONBOARDING,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
  ];
}
