import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/favourite_list_model.dart' as favourite;

class FavouritesController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  bool isFavouriteLoad = false;
  favourite.FavouriteListingModel? favouriteListingModel;

  @override
  void onInit() {
    super.onInit();
    favouriteListCall();
  }

  List<favourite.Data> get filteredFavourites {
    final favourites = favouriteListingModel?.data ?? <favourite.Data>[];
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return favourites;

    return favourites.where((item) {
      final team = item.team;
      return (team?.name ?? '').toLowerCase().contains(query) ||
          (team?.shortCode ?? '').toLowerCase().contains(query);
    }).toList();
  }

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // Favourites Listing Call
  Future<void> favouriteListCall() async {
    isFavouriteLoad = true;
    update();
    try {
      final response = await _apiHelper.getApi(Constants.favouriteListUrl);
      ApiResponse.getResponse(response);
      favouriteListingModel = favourite.FavouriteListingModel.fromJson(
        response.body,
      );
      isFavouriteLoad = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isFavouriteLoad = false;
      update();
    }
  }

  // Remove Favourites Listing Call
  Future<void> removeFavourite({String? teamID}) async {
    if (teamID == null || teamID.trim().isEmpty) return;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.removeFavouriteUrl, {
        "team_id": teamID,
      });
      ApiResponse.getResponse(response);
      await favouriteListCall();
      CustomLoaders.closeDialog();
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }
}
