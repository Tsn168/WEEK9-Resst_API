import '../../../model/artistr/artirst.dart';
import 'artist_repository.dart';

class ArtistRepositoryMock extends ArtistRepository {
  final List<Artist> _artists = [
    Artist(
      id: 'artist_1',
      name: 'Mock Artist 1',
      imageUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745',
    ),
    Artist(
      id: 'artist_2',
      name: 'Mock Artist 2',
      imageUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745',
    ),
  ];

  @override
  Future<List<Artist>> fetchArtists() async {
    return Future.delayed(const Duration(seconds: 1), () => _artists);
  }

  @override
  Future<Artist?> fetchArtistById(String id) async {
    return Future.delayed(const Duration(seconds: 1), () {
      return _artists.firstWhere(
        (artist) => artist.id == id,
        orElse: () => throw Exception("No artist with id $id"),
      );
    });
  }
}
