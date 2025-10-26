import 'package:flutter_test/flutter_test.dart';
import 'package:vastu_nest/core/services/api_service.dart';

void main() {
  group('API Connection Tests', () {
    late ApiService apiService;

    setUp(() {
      apiService = ApiService();
    });

    test('should connect to backend server', () async {
      final success = await apiService.testConnection();
      expect(success, isTrue, reason: 'Backend server connection failed');
    });

    test('should retrieve properties', () async {
      final properties = await apiService.getProperties();
      expect(properties, isNotNull, reason: 'Properties should not be null');
    });
  });
}