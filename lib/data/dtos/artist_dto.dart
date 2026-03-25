import '../../model/artistr/artirst.dart';

class ArtistDto {
  static Artist fromMap(String id, Map<String, dynamic> data) {
    return Artist(
      id: id,
      name: data['name'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson(Artist artist) {
    return {'name': artist.name, 'imageUrl': artist.imageUrl};
  }
}
