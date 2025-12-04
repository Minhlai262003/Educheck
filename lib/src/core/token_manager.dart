import 'package:shared_preferences/shared_preferences.dart';

abstract class TokenManager {
  Future<void> saveToken(String token, String tokenKey);
  Future<String?> getToken(String tokenKey);
  Future<void> clearAllTokens();
  Future<void> updateTokens(String accessToken, String refreshToken);
}

class TokenManagerImpl implements TokenManager {
  @override
  Future<void> saveToken(String token, String tokenKey) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(tokenKey, token);
  }

  @override
  Future<String?> getToken(String tokenKey) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(tokenKey);
  }

  @override
  Future<void> clearAllTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
  }
  @override
  Future<void> updateTokens(String accessToken, String refreshToken) async {
    await saveToken(accessToken, 'access_token');
    await saveToken(refreshToken, 'refresh_token');
  }
}
