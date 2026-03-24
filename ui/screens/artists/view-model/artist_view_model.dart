import 'package:flutter/material.dart';
import '../../../../data/repositories/artists/artist_repo.dart';
import '../../../../model/artists/artists.dart';
import '../../../utils/async_value.dart';

class ArtistViewModel extends ChangeNotifier {
  final ArtistsRepository artistsRepository;

  AsyncValue<List<Artists>> artistsValue = AsyncValue.loading();
  
  ArtistViewModel({required this.artistsRepository}){
    _init();
  }
  
  void _init () async {
    fetchArtist();
  }

  void fetchArtist() async {
    artistsValue = AsyncValue.loading();
    notifyListeners();
    try {
      List<Artists> artists = await artistsRepository.fetchArtists();
      artistsValue = AsyncValue.success(artists);
    } catch (e) {
      artistsValue = AsyncValue.error(e);
    }
    notifyListeners();
  }
  
}