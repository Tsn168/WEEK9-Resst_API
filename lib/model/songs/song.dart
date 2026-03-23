class Song {
  final String id;
  final String title;
  final String artistId;
  final int duration; // Duration in milliseconds
  final String imageUrl;

  Song({
    required this.id,
    required this.title,
    required this.artistId,
    required this.duration,
    required this.imageUrl,
  });

  @override
  String toString() {
    return 'Song(id: $id, title: $title, artistId: $artistId, duration: $duration, imageUrl: $imageUrl)';
  }
}
