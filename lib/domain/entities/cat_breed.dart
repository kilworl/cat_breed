class CatBreed {
  final String id;
  final String name;
  final String? description;
  final String? temperament;
  final String? origin;
  final String? lifeSpan;
  final int? intelligence;
  final int? adaptability;
  final String? imageUrl;
  final String? wikipediaUrl;

  const CatBreed({
    required this.id,
    required this.name,
    this.description,
    this.temperament,
    this.origin,
    this.lifeSpan,
    this.intelligence,
    this.adaptability,
    this.imageUrl,
    this.wikipediaUrl,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CatBreed && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
