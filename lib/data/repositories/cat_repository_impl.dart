import '../../domain/entities/cat_breed.dart';
import '../../domain/repositories/cat_repository.dart';
import '../datasources/cat_remote_datasource.dart';

class CatRepositoryImpl implements CatRepository {
  final CatRemoteDataSource remoteDataSource;

  CatRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CatBreed>> getBreeds() async {
    try {
      final breedModels = await remoteDataSource.fetchBreeds();
      return breedModels.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Repository error: $e');
    }
  }
}
