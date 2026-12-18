import 'package:flutter_test/flutter_test.dart';
import 'package:practical_work_11_2/shared/models/auth_response.dart';

void main() {
  group('AuthResponse', () {
    test('correctly parses token and user id', () {
      final response = AuthResponse.fromJson({
        'id': 4,
        'token': 'test_access_token',
      });

      expect(response.id, 4);
      expect(response.token, 'test_access_token');
    });

    test('handles missing token and id', () {
      final response = AuthResponse.fromJson({});

      expect(response.id, isNull);
      expect(response.token, isNull);
    });
  });
}
