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

  List<FavouriteMatchGroup> get filteredFavourites {
    final favourites = favouriteListingModel?.data ?? <favourite.Data>[];
    final query = searchQuery.value.trim().toLowerCase();
    final groupedFavourites = _groupByUserAndFixture(favourites);

    if (query.isEmpty) return groupedFavourites;

    return groupedFavourites
        .where(
          (group) => group.items.any((item) => _matchesSearch(item, query)),
        )
        .toList();
  }

  bool _matchesSearch(favourite.Data item, String query) {
    final team = item.team;
    return (team?.name ?? '').toLowerCase().contains(query) ||
        (team?.shortCode ?? '').toLowerCase().contains(query);
  }

  List<FavouriteMatchGroup> _groupByUserAndFixture(
    List<favourite.Data> favourites,
  ) {
    final grouped = <String, FavouriteMatchGroup>{};
    final ungrouped = <FavouriteMatchGroup>[];

    for (final item in favourites) {
      final userId = item.userId;
      final fixtureId = item.fixtureId;
      if (userId == null || fixtureId == null) {
        ungrouped.add(FavouriteMatchGroup(items: [item]));
        continue;
      }

      final key = '$userId-$fixtureId';
      grouped
          .putIfAbsent(
            key,
            () => FavouriteMatchGroup(
              userId: userId,
              fixtureId: fixtureId,
              items: <favourite.Data>[],
            ),
          )
          .items
          .add(item);
    }

    return [...grouped.values, ...ungrouped];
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
  Future<void> removeFavourite({String? fixtureId, String? teamId}) async {
    if (fixtureId == null ||
        fixtureId.trim().isEmpty ||
        teamId == null ||
        teamId.trim().isEmpty) {
      return;
    }
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.removeFavouriteUrl, {
        "fixture_id": fixtureId,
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

class FavouriteMatchGroup {
  final int? userId;
  final int? fixtureId;
  final List<favourite.Data> items;

  const FavouriteMatchGroup({this.userId, this.fixtureId, required this.items});
}
