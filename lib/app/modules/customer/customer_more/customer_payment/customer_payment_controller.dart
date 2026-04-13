// ignore_for_file: depend_on_referenced_packages
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/cart_listing_model.dart';
import 'package:capturepro/app/models/payment_transaction_model.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import '../../../widgets/custom_loader.dart';

class CustomerPaymentController extends GetxController {
  RxBool isLoading = false.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  CartListingModel? cartListingModel;
  PaymentAndTransactionModel? paymentAndTransactionModel;

  @override
  void onInit() {
    super.onInit();
    cartListingCall();
    // fetchData();
  }

  Future<String?> createSetupIntent() async {
    try {
      isLoading.value = true;
      final response = await _apiHelper.postApi(Constants.setupIntentUrl, {});
      ApiResponse.getResponse(response);
      final body = response.body;
      if (body is! Map) {
        Get.snackbar("Error", "Invalid setup intent response");
        return null;
      }

      final nestedData = body['data'];
      final clientSecret =
          body['client_secret'] ??
          body['clientSecret'] ??
          (nestedData is Map ? nestedData['client_secret'] : null) ??
          (nestedData is Map ? nestedData['clientSecret'] : null);

      if (clientSecret is String && clientSecret.isNotEmpty) {
        return clientSecret;
      }

      Get.snackbar("Error", "Failed to create setup intent");
      return null;
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
      return null;
    } catch (e) {
      Get.snackbar("Error", e.toString());
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Step 2: Confirm SetupIntent using Stripe
  Future<void> saveCard() async {
    try {
      final clientSecret = await createSetupIntent();
      if (clientSecret == null) return;
      isLoading.value = true;
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          merchantDisplayName: 'CapturePro',
          setupIntentClientSecret: clientSecret,
        ),
      );
      await Stripe.instance.presentPaymentSheet();
      final setupIntent = await Stripe.instance.retrieveSetupIntent(
        clientSecret,
      );
      final paymentMethodId = setupIntent.paymentMethodId;
      printLog("paymentMethodID ----->$paymentMethodId");
      Get.snackbar("Success", "Card saved successfully");
      cartListingCall();
      Get.back();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } on StripeException catch (e) {
      final stripeError = e.error;
      final message =
          stripeError.localizedMessage ??
          stripeError.message ??
          stripeError.code.name;
      Get.snackbar("Stripe Error", message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Cart Listing Call
  Future<void> cartListingCall() async {
    try {
      update();
      final response = await _apiHelper.getApi(Constants.cartListingUrl);
      ApiResponse.getResponse(response);
      cartListingModel = CartListingModel.fromJson(response.body);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      update();
    }
  }

  // Delete Cart
  Future<void> deleteCardCall({String? paymentMethodID}) async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.deleteCardUrl, {
        "paymentMethodID": paymentMethodID,
      });
      ApiResponse.getResponse(response);
      cartListingCall();
      CustomLoaders.closeDialog();
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Set Default Cart
  Future<void> setDefaultCardCall({String? paymentMethodID}) async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.setDefaultCardUrl, {
        "paymentMethodID": paymentMethodID,
      });
      ApiResponse.getResponse(response);
      cartListingCall();
      CustomLoaders.closeDialog();
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  Future<void> payementAndTransactionCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(
        Constants.paymentTransactionUrl,
        {"pageNo": ""},
      );
      ApiResponse.getResponse(response);
      paymentAndTransactionModel = PaymentAndTransactionModel.fromJson(
        response.body,
      );
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.CUSTOMER_PAYMENT_TRANSACTION);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }
}
