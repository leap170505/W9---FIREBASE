import '../../model/artists/artists.dart';

class ArtistsDto {
  static const String idKey = 'id';
  static const String genreKey = 'genre';
  static const String imageUrlKey = 'imageUrl';
  static const String nameKey = 'name';

  static Artists fromJson(Map<String, dynamic> json, String id) {
    assert(json[genreKey] is String);
    assert(json[imageUrlKey] is String);
    assert(json[nameKey] is String);

    return Artists(
      id: id,
      name: json[nameKey],
      genre: json[genreKey],
      imageUrl: Uri.parse(json[imageUrlKey]),
    );
  }

  /// Convert Song to JSON
  Map<String, dynamic> toJson(Artists artist) {
    return {
      idKey: artist.id,
      genreKey: artist.genre,
      nameKey: artist.name,
      imageUrlKey: artist.imageUrl.toString(),
    };
  }


}
