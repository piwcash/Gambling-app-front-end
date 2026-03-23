import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/customer_bid_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/custom_loader.dart';

class CustomerBidsController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  bool isLoadUserJob = false;
  CustomerBidModel? customerBidModel;
  List<Data> filteredReceivedBids = [];
  TextEditingController searchReceivedBid = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    searchReceivedBid.addListener(filterReceivedBidByUserName);
    userFetchBidList();
  }

  @override
  void onClose() {
    searchReceivedBid.removeListener(filterReceivedBidByUserName);
    searchReceivedBid.dispose();
    super.onClose();
  }

  // User fetch bid list
  Future<void> userFetchBidList() async {
    try {
      isLoadUserJob = true;
      update();
      final response = await _apiHelper.postApi(Constants.userGetBidUrl, {});
      ApiResponse.getResponse(response);
      customerBidModel = CustomerBidModel.fromJson(response.body);
      filterReceivedBidByUserName();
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

  // Change bid status
  Future<void> changeBidStatusCall({String? projectID, String? bidID}) async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.changeBidStatusUrl, {
        "project_id": projectID,
        "bid_id": bidID,
        "status": "1",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      userFetchBidList();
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

  void filterReceivedBidByUserName() {
    final query = searchReceivedBid.text.trim().toLowerCase();
    final allBids = customerBidModel?.data ?? [];

    if (query.isEmpty) {
      filteredReceivedBids = List<Data>.from(allBids);
    } else {
      filteredReceivedBids = allBids.where((bid) {
        final userName = (bid.user?.fullName ?? "").toLowerCase();
        return userName.contains(query);
      }).toList();
    }
    update();
  }
}
