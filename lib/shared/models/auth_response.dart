class AuthResponse {
  final int? id;
  final String? token;

  const AuthResponse({this.id, this.token});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      id: json['id'] is int ? json['id'] as int : null,
      token: json['token'] as String?,
    );
  }
}
