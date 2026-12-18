import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';
  static const _rememberKey = 'remember_me';

  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
    required bool rememberMe,
  }) async {
    await _storage.write(key: _accessKey, value: accessToken);

    if (refreshToken != null) {
      await _storage.write(key: _refreshKey, value: refreshToken);
    }

    await _storage.write(
      key: _rememberKey,
      value: rememberMe.toString(),
    );
  }

  Future<String?> getAccessToken() =>
      _storage.read(key: _accessKey);

  Future<String?> getRefreshToken() =>
      _storage.read(key: _refreshKey);

  Future<bool> getRememberMe() async {
    return await _storage.read(key: _rememberKey) == 'true';
  }

  Future<void> clearTokens() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
    await _storage.delete(key: _rememberKey);
  }
}
