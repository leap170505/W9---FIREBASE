import 'dart:convert';

import 'package:http/http.dart' as http;
import '../../../model/artists/artists.dart';
import '../../dtos/artists_dto.dart';
import 'artist_repo.dart';

class ArtistRepoFirebase extends ArtistsRepository {
  final Uri artistsUri = Uri.https(
    'week-8-practice-453c9-default-rtdb.asia-southeast1.firebasedatabase.app',
    '/artists.json',
  );
  @override
  Future<List<Artists>> fetchArtists() async {
    final http.Response response = await http.get(artistsUri);
    if (response.statusCode == 200) {
      final Map<String, dynamic> artistJson = json.decode(response.body);
      List<Artists> artist = [];
      for (var artitst in artistJson.entries) {
        artist.add(ArtistsDto.fromJson(artitst.value, artitst.key));
      }
      return artist;
    } else {
      throw Exception('Failed to load artists');
    }
  }

  @override
  Future<Artists?> fetchArtistById(String id) async {
    final http.Response response = await http.get(artistsUri);
    if (response.statusCode == 200) {
      final Map<String, dynamic> artistJson = json.decode(response.body);
      for (var artitst in artistJson.entries) {
        if (artitst.key == id) {
          return ArtistsDto.fromJson(artitst.value, artitst.key);
        }
      }
      return null;
    } else {
      throw Exception('Failed to load artists');
    }
  }
}
