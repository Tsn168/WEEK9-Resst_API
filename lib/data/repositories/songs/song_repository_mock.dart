// song_repository_mock.dart

import '../../../model/songs/song.dart';
import 'song_repository.dart';

class SongRepositoryMock implements SongRepository {
  final List<Song> _songs = [
    Song(
      id: 's1',
      title: 'Mock Song 1',
      artistId: 'artist_1',
      duration: 210000,
      imageUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745',
    ),
    Song(
      id: 's2',
      title: 'Mock Song 2',
      artistId: 'artist_2',
      duration: 180000,
      imageUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745',
    ),
    // Add more mock songs as needed
  ];

  @override
  Future<List<Song>> fetchSongs() async {
    return Future.delayed(Duration(seconds: 1), () => _songs);
  }

  @override
  Future<Song?> fetchSongById(String id) async {
    return Future.delayed(Duration(seconds: 1), () {
      return _songs.firstWhere(
        (song) => song.id == id,
        orElse: () => throw Exception("No song with id $id in the database"),
      );
    });
  }
}
