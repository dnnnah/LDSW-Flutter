class Game {
  final int id;
  final String name;
  final String backgroundImage;
  final double rating;
  final int ratingsCount;
  final List<String> genres;

  const Game({
    required this.id,
    required this.name,
    required this.backgroundImage,
    required this.rating,
    required this.ratingsCount,
    required this.genres,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    final genres = (json['genres'] as List<dynamic>? ?? [])
        .map((g) => g['name'] as String)
        .toList();

    return Game(
      id: json['id'] as int,
      name: json['name'] as String,
      backgroundImage: json['background_image'] as String? ?? '',
      rating: (json['rating'] as num).toDouble(),
      ratingsCount: json['ratings_count'] as int? ?? 0,
      genres: genres,
    );
  }
}
