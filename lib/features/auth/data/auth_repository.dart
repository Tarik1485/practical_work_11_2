import 'package:dio/dio.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/token_storage.dart';
import '../../../shared/models/auth_response.dart';

class AuthRepository {
  final DioClient client;
  final TokenStorage tokenStorage;

  AuthRepository({
    required this.client,
    required this.tokenStorage,
  });

  Future<AuthResponse> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    try {
      final response = await client.dio.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode != 200) {
        throw AppException(
          response.data?['error']?.toString() ?? 'Не вдалося увійти.',
          statusCode: response.statusCode,
        );
      }

      final result = AuthResponse.fromJson(
        Map<String, dynamic>.from(response.data),
      );

      final token = result.token;
      if (token == null || token.isEmpty) {
        throw const AppException('Сервер не повернув токен.');
      }

      await tokenStorage.saveTokens(
        accessToken: token,
        rememberMe: rememberMe,
      );

      return result;
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    }
  }

  Future<AuthResponse> register({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    try {
      final response = await client.dio.post(
        ApiEndpoints.register,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw AppException(
          response.data?['error']?.toString() ?? 'Не вдалося зареєструватися.',
          statusCode: response.statusCode,
        );
      }

      final result = AuthResponse.fromJson(
        Map<String, dynamic>.from(response.data),
      );

      final token = result.token;
      if (token == null || token.isEmpty) {
        throw const AppException('Сервер не повернув токен.');
      }

      await tokenStorage.saveTokens(
        accessToken: token,
        rememberMe: rememberMe,
      );

      return result;
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    }
  }

  Future<bool> restoreSession() async {
    final rememberMe = await tokenStorage.getRememberMe();
    final token = await tokenStorage.getAccessToken();

    return rememberMe && token != null && token.isNotEmpty;
  }

  Future<void> logout() async {
    await tokenStorage.clearTokens();
  }
}
