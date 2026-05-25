import 'package:get/get.dart';

class YourFavouriteController extends GetxController {
  final clubFavorites = const [
    FavoriteTeam(name: 'Manchest...', league: 'Premier League'),
    FavoriteTeam(name: 'Arsenal', league: 'Premier League'),
  ];

  final nationalFavorites = const [
    FavoriteTeam(name: 'Manchest...', league: 'National teams'),
    FavoriteTeam(name: 'Manchest...', league: 'National teams'),
  ];
}

class FavoriteTeam {
  final String name;
  final String league;

  const FavoriteTeam({required this.name, required this.league});
}
