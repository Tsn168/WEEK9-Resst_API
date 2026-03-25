import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/artists/artist.dart';
import '../../../utils/async_value.dart';
import '../../../widgets/artist/artist_tile.dart';
import '../view_model/artists_view_model.dart';

class ArtistsContent extends StatelessWidget {
  const ArtistsContent({super.key});

  @override
  Widget build(BuildContext context) {
    ArtistsViewModel viewModel = context.watch<ArtistsViewModel>();
    AsyncValue<List<Artist>> asyncValue = viewModel.artistsValue;

    Widget content;
    switch (asyncValue.state) {
      case AsyncValueState.loading:
        content = const Center(child: CircularProgressIndicator());
        break;
      case AsyncValueState.error:
        content = Center(child: Text('Error: ${asyncValue.error}'));
        break;
      case AsyncValueState.data:
        final artists = asyncValue.data ?? [];
        content = ListView.builder(
          itemCount: artists.length,
          itemBuilder: (context, index) {
            final artist = artists[index];
            return ArtistTile(artist: artist);
          },
        );
        break;
    }

    return Padding(padding: const EdgeInsets.all(8.0), child: content);
  }
}
