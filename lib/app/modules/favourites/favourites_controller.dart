import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavouritesController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;

  final List<FavouriteTeamModel> favourites = const [
    FavouriteTeamModel(
      name: 'Manchester City',
      league: 'Premier League',
      logoType: FavouriteTeamLogoType.manchesterCity,
    ),
    FavouriteTeamModel(
      name: 'Arsenal',
      league: 'La Liga',
      logoType: FavouriteTeamLogoType.arsenal,
    ),
    FavouriteTeamModel(
      name: 'Manchester United',
      league: 'La Liga',
      logoType: FavouriteTeamLogoType.manchesterUnited,
    ),
  ];

  List<FavouriteTeamModel> get filteredFavourites {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return favourites;

    return favourites.where((team) {
      return team.name.toLowerCase().contains(query) ||
          team.league.toLowerCase().contains(query);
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
}

enum FavouriteTeamLogoType { manchesterCity, arsenal, manchesterUnited }

class FavouriteTeamModel {
  final String name;
  final String league;
  final FavouriteTeamLogoType logoType;

  const FavouriteTeamModel({
    required this.name,
    required this.league,
    required this.logoType,
  });
}
