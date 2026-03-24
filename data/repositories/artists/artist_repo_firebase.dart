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
  Future<Artists?> fetchArtistById(String id) {
    // TODO: implement fetchArtistById
    throw UnimplementedError();
  }
}

// import 'dart:convert';

// import 'package:http/http.dart' as http;

// import '../../../model/songs/song.dart';
// import '../../dtos/song_dto.dart';
// import 'song_repository.dart';

// class SongRepositoryFirebase extends SongRepository {
//   final Uri songsUri = Uri.https(
//     'week-8-practice-453c9-default-rtdb.asia-southeast1.firebasedatabase.app',
//     '/songs.json',
//   );

//   @override
//   Future<List<Song>> fetchSongs() async {
//     final http.Response response = await http.get(songsUri);

//     if (response.statusCode == 200) {
//       // 1 - Send the retrieved list of songs
//       final Map<String, dynamic> songJson = json.decode(response.body);
//       List<Song> songs = [];

//       for (var song in songJson.entries) {
//         songs.add(SongDto.fromJson(song.value, song.key));
//       }

//       return songs;
//     } else {
//       // 2- Throw expcetion if any issue
//       throw Exception('Failed to load posts');
//     }
//   }

//   @override
//   Future<Song?> fetchSongById(String id) async {}
// }
