class Artists {
  final String id;
  final String genre;
  final Uri imageUrl;
  final String name;

  Artists({required this.genre, required this.imageUrl, required this.name, required this.id});

  @override
  String toString() {
    return 'Artists(name: $name, genre: $genre, imageUrl: $imageUrl)';
  }
}
