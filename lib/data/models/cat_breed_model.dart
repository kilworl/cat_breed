import '../../domain/entities/cat_breed.dart';

class CatBreedModel extends CatBreed {
  const CatBreedModel({
    required super.id,
    required super.name,
    super.description,
    super.temperament,
    super.origin,
    super.lifeSpan,
    super.intelligence,
    super.adaptability,
    super.imageUrl,
    super.wikipediaUrl,
  });

  factory CatBreedModel.fromJson(Map<String, dynamic> json) {
    // Get image URL from reference_image_id
    String? imageUrl;
    if (json['reference_image_id'] != null) {
      // Construct image URL from reference ID using CDN
      imageUrl =
          'https://cdn2.thecatapi.com/images/${json['reference_image_id']}.jpg';
    }

    return CatBreedModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      temperament: json['temperament'] as String?,
      origin: json['origin'] as String?,
      lifeSpan: json['life_span'] as String?,
      intelligence: json['intelligence'] as int?,
      adaptability: json['adaptability'] as int?,
      imageUrl: imageUrl,
      wikipediaUrl: json['wikipedia_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'temperament': temperament,
      'origin': origin,
      'life_span': lifeSpan,
      'intelligence': intelligence,
      'adaptability': adaptability,
      'image': imageUrl != null ? {'url': imageUrl} : null,
      'wikipedia_url': wikipediaUrl,
    };
  }

  CatBreed toEntity() {
    return CatBreed(
      id: id,
      name: name,
      description: description,
      temperament: temperament,
      origin: origin,
      lifeSpan: lifeSpan,
      intelligence: intelligence,
      adaptability: adaptability,
      imageUrl: imageUrl,
      wikipediaUrl: wikipediaUrl,
    );
  }
}
