// import '../../model/songs/song.dart';

// class SongDto {
//   static const String idKey = 'id';
//   static const String titleKey = 'name';
//   static const String artistKey = 'artists';
//   static const String imageUrlKey = 'imageUrl';
//   static const String songUrlKey = 'songUrl';

//   // static Song fromMap(Map<String, dynamic> json) {
//   //   assert(json[idKey] is String);
//   //   assert(json[titleKey] is String);
//   //   assert(json[artistKey] is String);
//   //   assert(json[durationKey] is int);

//   //   return Song(
//   //     id: json[idKey],
//   //     title: json[titleKey],
//   //     artistId: json[artistKey],
//   //     duration: Duration(milliseconds: json[durationKey]),
//   //   );
//   // }
//   static Song fromMap(String id, Map<String, dynamic> data) {
//     return Song(
//       id: id,
//       title: data[titleKey],
//       artistId: data[artistKey] ?? '',
//       imageUrl: data[imageUrlKey] ?? '',
//       songurl: data[songUrlKey] ?? '',
//     );
//   }

//   static Song fromJson(Map<String, dynamic> json) {
//     return Song(id: json[idKey], title: json[titleKey]);
//   }

//   /// Convert Song to JSON
//   Map<String, dynamic> toJson(Song song) {
//     return {
//       titleKey: song.title,
//       artistKey: song.artistId,
//       imageUrlKey: song.imageUrl,
//       songUrlKey: song.songurl,
//     };
//   }
// }
import '../../model/songs/song.dart';

class SongDto {
  static Song fromMap(String id, Map<String, dynamic> data) {
    return Song(
      id: id,
      title: data['title'] ?? '',
      artistId: data['artistId'] ?? '',
      duration: data['duration'] ?? 0,
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson(Song song) {
    return {
      'title': song.title,
      'artistId': song.artistId,
      'duration': song.duration,
      'imageUrl': song.imageUrl,
    };
  }
}
