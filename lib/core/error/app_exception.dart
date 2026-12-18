class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException(this.message, {this.statusCode});

  factory AppException.fromDio(dynamic error) {
    final type = error.type.toString();

    if (type.contains('connectionTimeout')) {
      return const AppException('Час підключення вичерпано.');
    }
    if (type.contains('sendTimeout')) {
      return const AppException('Час відправлення запиту вичерпано.');
    }
    if (type.contains('receiveTimeout')) {
      return const AppException('Сервер занадто довго відповідає.');
    }
    if (type.contains('connectionError')) {
      return const AppException('Немає підключення до інтернету.');
    }
    if (type.contains('cancel')) {
      return const AppException('Запит скасовано.');
    }

    final status = error.response?.statusCode;
    if (status != null) {
      return AppException(
        'Помилка сервера. Код: $status',
        statusCode: status,
      );
    }

    return const AppException('Сталася невідома мережева помилка.');
  }

  @override
  String toString() => message;
}
