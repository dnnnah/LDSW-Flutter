import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthUser {
  final String uid;
  final String email;
  final String idToken;

  const AuthUser({
    required this.uid,
    required this.email,
    required this.idToken,
  });
}

class AuthService {
  static const _apiKey = 'AIzaSyAKlQQOAe-MhTBI_lQm8sn_Ih0n_j78LLo';
  static const _baseUrl = 'https://identitytoolkit.googleapis.com/v1/accounts';

  AuthUser? _currentUser;
  AuthUser? get currentUser => _currentUser;

  // Registro
  Future<AuthUser> register({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$_baseUrl:signUp?key=$_apiKey');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'email': email,
        'password': password,
        'returnSecureToken': true,
      }),
    );

    final data = json.decode(response.body);

    if (data['error'] != null) {
      throw AuthException(data['error']['message'] as String);
    }

    _currentUser = AuthUser(
      uid: data['localId'] as String,
      email: data['email'] as String,
      idToken: data['idToken'] as String,
    );

    return _currentUser!;
  }

  // Login
  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$_baseUrl:signInWithPassword?key=$_apiKey');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'email': email,
        'password': password,
        'returnSecureToken': true,
      }),
    );

    final data = json.decode(response.body);

    if (data['error'] != null) {
      throw AuthException(data['error']['message'] as String);
    }

    _currentUser = AuthUser(
      uid: data['localId'] as String,
      email: data['email'] as String,
      idToken: data['idToken'] as String,
    );

    return _currentUser!;
  }

  // Logout
  void logout() {
    _currentUser = null;
  }
}

class AuthException implements Exception {
  final String message;
  const AuthException(this.message);

  @override
  String toString() => message;
}
