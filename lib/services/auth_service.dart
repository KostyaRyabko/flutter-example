class AuthService {
  static Future<Map<String, dynamic>> register(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));
    return {'token': 'mock_token_123'};
  }
}
