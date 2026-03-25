class Artist {
  final String id;
  final String name;
  final String imageUrl;

  Artist({required this.id, required this.name, required this.imageUrl});

  @override
  String toString() {
    return 'Artist(id: $id, name: $name, imageUrl: $imageUrl)';
  }
}
