import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/my_job_list_model.dart';
import 'package:capturepro/app/models/pro_job_detail_model.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProBidsController extends GetxController {
  TextEditingController bidAmount = TextEditingController();
  TextEditingController bidProposal = TextEditingController();

  final ApiHelper _apiHelper = ApiHelper.to;
  JobDetailModel? jobDetailModel;
  MyJobListModel? myJobListModel;
  bool isLoadMyJob = false;

  @override
  void onInit() {
    super.onInit();
    myJobLisingCall();
  }

  // Add bid validation
  bool addBidValidation() {
    if (bidAmount.text.isEmpty) {
      Get.snackbar("Error", "Bids amount is required.");
      return false;
    }
    if (double.tryParse(bidAmount.text.trim()) == null) {
      Get.snackbar("Error", "Bid amount must be a valid number.");
      return false;
    }
    if (bidProposal.text.isEmpty) {
      Get.snackbar("Error", "Bids proposal is required.");
      return false;
    }
    return true;
  }

  // Add bid call
  Future<void> addBidCall(String? projectID) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.addBidUrl, {
        "project_id": projectID,
        "bid_amount": bidAmount.text.trim(),
        "description": bidProposal.text.trim(),
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      clearBid();
      Get.back();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Job details call
  Future<void> jobDetailCall(String? jobId, {String? log}) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.jobDetailUrl, {
        "job_id": jobId,
      });
      ApiResponse.getResponse(response);
      jobDetailModel = JobDetailModel.fromJson(response.body);
      update();
      CustomLoaders.closeDialog();
      Get.toNamed(
        Routes.PRO_JOB_DETAILS,
        parameters: {'comingFrom': log.toString()},
      );
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // My job accept listing call
  Future<void> myJobLisingCall() async {
    isLoadMyJob = true;
    update();
    try {
      final response = await _apiHelper.postApi(
        Constants.proMyJobListingUrl,
        {},
      );
      ApiResponse.getResponse(response);
      myJobListModel = MyJobListModel.fromJson(response.body);
      update();
      isLoadMyJob = false;
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadMyJob = false;
      update();
    }
  }

  // Clear bid data
  void clearBid() {
    bidAmount.clear();
    bidProposal.clear();
  }
}
