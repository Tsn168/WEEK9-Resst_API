import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../model/artistr/artirst.dart';
import '../../dtos/artist_dto.dart';
import 'artist_repository.dart';

class ArtistRepositoryFirebase extends ArtistRepository {
  final Uri artistsUri = Uri.https(
    'week-8-practice-b36b1-default-rtdb.asia-southeast1.firebasedatabase.app',
    '/artists.json',
  );

  @override
  Future<List<Artist>> fetchArtists() async {
    final http.Response response = await http.get(artistsUri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> artistsData = json.decode(response.body);
      final List<Artist> artists = [];

      artistsData.forEach((artistId, artistData) {
        artists.add(ArtistDto.fromMap(artistId, artistData));
      });
      return artists;
    } else {
      throw Exception('Failed to load artists');
    }
  }

  @override
  Future<Artist?> fetchArtistById(String id) async {
    return null;
  }
}
