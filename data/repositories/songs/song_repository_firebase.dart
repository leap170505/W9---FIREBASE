import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../model/artists/artists.dart';
import '../../../model/songs/song.dart';
import '../../dtos/song_dto.dart';
import '../artists/artist_repo_firebase.dart';
import 'song_repository.dart';

class SongRepositoryFirebase extends SongRepository {
  final Uri songsUri = Uri.https(
    'week-8-practice-453c9-default-rtdb.asia-southeast1.firebasedatabase.app',
    '/songs.json',
  );

  @override
  Future<List<Song>> fetchSongs() async {
    final http.Response response = await http.get(songsUri);

    if (response.statusCode == 200) {
      // 1 - Send the retrieved list of songs
      final Map<String, dynamic> songJson = json.decode(response.body);
      List<Song> songs = [];

      for (var songEntries in songJson.entries) {
        Song song = SongDto.fromJson(songEntries.value, songEntries.key);
        final artistRepo = ArtistRepoFirebase();
        Artists? artists = await artistRepo.fetchArtistById(song.artistId);
        songs.add(Song(id: song.id, title:song.title, artistId: song.artistId, duration: song.duration, imageUrl: song.imageUrl, artist: artists));
      }

      return songs;
    } else {
      // 2- Throw expcetion if any issue
      throw Exception('Failed to load posts');
    }
  }

  @override
  Future<Song?> fetchSongById(String id) async {}

}
