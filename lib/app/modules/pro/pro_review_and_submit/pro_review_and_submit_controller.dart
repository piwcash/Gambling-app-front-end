import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/get_profile_model.dart';
import 'package:get/get.dart';

class ProReviewAndSubmitController extends GetxController {
  RxBool isConsentGiven = false.obs;
  RxBool isAgree = false.obs;

  // Account info
  final String name = 'Sarah Johnson';
  final String email = 'sarah@email.com';
  final String profileImage =
      'https://randomuser.me/api/portraits/women/44.jpg';

  // Business info
  final String businessType = 'Individual';
  final String legalName = 'Sarah Johnson';
  final String country = 'United States';
  // Linked account
  final String accountName = 'Stripe Connect';
  final String accountId = 'acct_1PzX9ZL';
  // Identity
  final bool isVerified = true;
  // Bank details
  final String bankName = 'Bank of America';
  final String last4 = '4321';
  final String currency = 'USD';
  // Payment info
  final String payoutSchedule = 'Daily';
  final String payoutCurrency = 'USD';
  final String minimumPayout = '\$10.00';
  final ApiHelper _apiHelper = ApiHelper.to;
  GetProfileModel? profileModel;
  bool isLoadReviewSubmit = false;

  @override
  void onInit() {
    super.onInit();
    getProfileApi();
  }

  // Fetch Get Profile Api
  Future<void> getProfileApi() async {
    try {
      isLoadReviewSubmit = true;
      update();
      final response = await _apiHelper.getApi(Constants.getProfileUrl);
      ApiResponse.getResponse(response);
      profileModel = GetProfileModel.fromJson(response.body);
      isLoadReviewSubmit = false;
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadReviewSubmit = false;
      update();
    }
  }
}
