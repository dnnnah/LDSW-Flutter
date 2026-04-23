import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/game_model.dart';

abstract class GameServiceBase {
  Future<List<Game>> fetchGames();
}

class GameService implements GameServiceBase {
  GameService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _apiKey = '42c4c3e5a4bb45398a05ec6ad59e62cf';
  static const _baseUrl = 'https://api.rawg.io/api';

  @override
  Future<List<Game>> fetchGames() async {
    final uri = Uri.parse(
      '$_baseUrl/games?key=$_apiKey&page_size=20&ordering=-rating',
    );

    final response = await _client.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>;
      return results
          .map((j) => Game.fromJson(j as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Error HTTP ${response.statusCode}');
  }
}
