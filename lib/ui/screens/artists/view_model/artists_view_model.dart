import 'package:flutter/material.dart';
import '../../../../data/repositories/artists/artist_repository.dart';
import '../../../../model/artistr/artirst.dart';
import '../../../utils/async_value.dart';

class ArtistsViewModel extends ChangeNotifier {
  final ArtistRepository artistRepository;

  AsyncValue<List<Artist>> artistsValue = AsyncValue.loading();

  ArtistsViewModel({required this.artistRepository}) {
    _init();
  }

  void _init() async {
    fetchArtists();
  }

  void fetchArtists() async {
    try {
      artistsValue = AsyncValue.loading();
      notifyListeners();

      final artists = await artistRepository.fetchArtists();
      artistsValue = AsyncValue.success(artists);
      notifyListeners();
    } catch (e) {
      artistsValue = AsyncValue.error(e);
      notifyListeners();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}
