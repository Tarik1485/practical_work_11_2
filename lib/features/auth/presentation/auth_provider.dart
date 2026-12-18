import 'package:flutter/foundation.dart';

import '../../../core/error/app_exception.dart';
import '../data/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository repository;

  AuthProvider({required this.repository});

  bool isLoading = false;
  bool isAuthenticated = false;
  String? errorMessage;

  Future<void> checkAuth() async {
    isLoading = true;
    notifyListeners();

    try {
      isAuthenticated = await repository.restoreSession();
    } catch (_) {
      isAuthenticated = false;
    }

    isLoading = false;
    notifyListeners();
  }

  Future<bool> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await repository.login(
        email: email,
        password: password,
        rememberMe: rememberMe,
      );

      isAuthenticated = true;
      return true;
    } on AppException catch (error) {
      errorMessage = error.message;
      return false;
    } catch (_) {
      errorMessage = 'Сталася непередбачена помилка.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await repository.register(
        email: email,
        password: password,
        rememberMe: rememberMe,
      );

      isAuthenticated = true;
      return true;
    } on AppException catch (error) {
      errorMessage = error.message;
      return false;
    } catch (_) {
      errorMessage = 'Сталася непередбачена помилка.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await repository.logout();
    isAuthenticated = false;
    errorMessage = null;
    notifyListeners();
  }
}
