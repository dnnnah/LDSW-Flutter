import 'dart:convert';
import 'package:http/http.dart' as http;

class Favorite {
  final String docId;
  final int gameId;
  final String name;
  final double rating;
  final String imageUrl;

  const Favorite({
    required this.docId,
    required this.gameId,
    required this.name,
    required this.rating,
    required this.imageUrl,
  });

  factory Favorite.fromFirestore(String docId, Map<String, dynamic> fields) {
    final gameIdField = fields['gameId'] as Map<String, dynamic>?;
    final ratingField = fields['rating'] as Map<String, dynamic>?;

    return Favorite(
      docId: docId,
      gameId:
          int.tryParse(gameIdField?['integerValue']?.toString() ?? '0') ?? 0,
      name:
          (fields['name'] as Map<String, dynamic>?)?['stringValue']
              as String? ??
          '',
      rating:
          double.tryParse(ratingField?['doubleValue']?.toString() ?? '0') ??
          0.0,
      imageUrl:
          (fields['imageUrl'] as Map<String, dynamic>?)?['stringValue']
              as String? ??
          '',
    );
  }
}

class FavoritesService {
  static const _projectId = 'gamevault-flutter';
  static const _baseUrl =
      'https://firestore.googleapis.com/v1/projects/$_projectId/databases/(default)/documents';

  // Leer favoritos
  Future<List<Favorite>> getFavorites() async {
    final uri = Uri.parse('$_baseUrl/favorites');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      final documents = data['documents'] as List<dynamic>? ?? [];

      return documents.map((doc) {
        final name = (doc['name'] as String).split('/').last;
        final fields = doc['fields'] as Map<String, dynamic>? ?? {};
        return Favorite.fromFirestore(name, fields);
      }).toList();
    }

    return [];
  }

  // Agregar favorito
  Future<void> addFavorite({
    required int gameId,
    required String name,
    required double rating,
    required String imageUrl,
  }) async {
    final uri = Uri.parse('$_baseUrl/favorites');
    final body = json.encode({
      'fields': {
        'gameId': {'integerValue': gameId.toString()},
        'name': {'stringValue': name},
        'rating': {'doubleValue': rating},
        'imageUrl': {'stringValue': imageUrl},
      },
    });

    await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );
  }

  // Eliminar favorito
  Future<void> removeFavorite(String docId) async {
    final uri = Uri.parse('$_baseUrl/favorites/$docId');
    await http.delete(uri);
  }
}
