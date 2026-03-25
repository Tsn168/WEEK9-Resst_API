import '../../../model/artistr/artirst.dart';

abstract class ArtistRepository {
  Future<List<Artist>> fetchArtists();
  Future<Artist?> fetchArtistById(String id);
}
