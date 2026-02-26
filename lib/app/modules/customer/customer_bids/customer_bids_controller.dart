import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/customer_bid_model.dart';
import 'package:get/get.dart';

class CustomerBidsController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  bool isLoadUserJob = false;
  CustomerBidModel? customerBidModel;

  @override
  void onInit() {
    super.onInit();
    userJobDetailCall();
  }

  // User fetch bid list
  Future<void> userJobDetailCall() async {
    try {
      isLoadUserJob = true;
      update();
      final response = await _apiHelper.postApi(Constants.userGetBidUrl, {});
      ApiResponse.getResponse(response);
      customerBidModel = CustomerBidModel.fromJson(response.body);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadUserJob = false;
      update();
    }
  }
}
