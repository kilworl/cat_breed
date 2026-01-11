import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../models/cat_breed_model.dart';

abstract class CatRemoteDataSource {
  Future<List<CatBreedModel>> fetchBreeds();
}

class CatRemoteDataSourceImpl implements CatRemoteDataSource {
  final http.Client client;

  CatRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CatBreedModel>> fetchBreeds() async {
    try {
      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.breedsEndpoint}',
      );

      final response = await client.get(uri, headers: ApiConstants.headers);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);

        return jsonList
            .map((json) => CatBreedModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(
          'Failed to load breeds. Status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching breeds: $e');
    }
  }
}
