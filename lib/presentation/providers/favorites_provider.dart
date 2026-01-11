import 'package:flutter/material.dart';
import '../../domain/entities/cat_breed.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = {};

  Set<String> get favoriteIds => _favoriteIds;

  bool isFavorite(String breedId) {
    return _favoriteIds.contains(breedId);
  }

  void toggleFavorite(CatBreed breed) {
    if (_favoriteIds.contains(breed.id)) {
      _favoriteIds.remove(breed.id);
    } else {
      _favoriteIds.add(breed.id);
    }
    notifyListeners();
  }

  List<CatBreed> getFavorites(List<CatBreed> allBreeds) {
    return allBreeds.where((breed) => _favoriteIds.contains(breed.id)).toList();
  }
}
