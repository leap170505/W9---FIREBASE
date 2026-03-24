import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/artists/artist_repo.dart';
import 'view-model/artist_view_model.dart';
import 'widgets/artist_content.dart';

class ArtistScreen extends StatelessWidget {
  const ArtistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          ArtistViewModel(artistsRepository: context.read<ArtistsRepository>()),
      child: ArtistContent(),
    );
  }
}
