import 'package:flutter/material.dart';
import '../../domain/entities/cat_breed.dart';
import '../../domain/usecases/get_cat_breeds.dart';

enum BreedsStatus { initial, loading, success, error }

class CatBreedsProvider extends ChangeNotifier {
  final GetCatBreeds getCatBreeds;

  CatBreedsProvider({required this.getCatBreeds});

  // State
  BreedsStatus _status = BreedsStatus.initial;
  List<CatBreed> _breeds = [];
  String _errorMessage = '';

  // Getters
  BreedsStatus get status => _status;
  List<CatBreed> get breeds => _breeds;
  String get errorMessage => _errorMessage;
  bool get isLoading => _status == BreedsStatus.loading;
  bool get hasError => _status == BreedsStatus.error;
  bool get hasData => _status == BreedsStatus.success && _breeds.isNotEmpty;

  // Fetch breeds
  Future<void> fetchBreeds() async {
    _status = BreedsStatus.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _breeds = await getCatBreeds();
      _status = BreedsStatus.success;
      notifyListeners();
    } catch (e) {
      _status = BreedsStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // Retry
  Future<void> retry() async {
    await fetchBreeds();
  }
}
