import 'package:flutter_test/flutter_test.dart';
import '../services/api_service.dart';
import '../models/property.dart';
import 'package:mongo_dart/mongo_dart.dart';

void main() {
  test('Database connection and operations test', () async {
    final apiService = ApiService();
    
    try {
      print('Testing Backend Service connection...');
      final isConnected = await apiService.testConnection();
      expect(isConnected, true, reason: 'Backend service connection failed');
      print('Connection successful!');

      // Test database operations
      print('\nTesting database operations...');
      
      // Test adding a sample property
      print('\n1. Adding sample property...');
      final sampleProperty = Property(
        id: ObjectId(), // Generate a new ID
        title: 'Test Property',
        description: 'A test property listing',
        imageUrl: 'https://example.com/image.jpg',
        location: 'Test Location',
        price: 1000000,
        features: ['Feature 1', 'Feature 2'],
        vastuDetails: {
          'direction': 'North',
          'score': 85
        }
      );
      
      final addSuccess = await apiService.addProperty(sampleProperty);
      if (!addSuccess) {
        throw Exception('Failed to add sample property');
      }
      print('Sample property added successfully');

      // Test retrieving properties
      print('\n2. Retrieving properties...');
      final properties = await apiService.getProperties();
      print('Found ${properties.length} properties');
      for (var prop in properties) {
        print('- ${prop.title}');
      }

      print('\nProperty tests completed successfully!');
      
      // Add test assertions
      expect(addSuccess, true, reason: 'Failed to add sample property');
      expect(properties.isNotEmpty, true, reason: 'No properties found');
      expect(properties.first.title, 'Test Property', reason: 'Property title mismatch');
      
    } catch (e) {
      print('\nError during testing: $e');
      print('Stack trace:');
      print(e);
      fail('Test failed with error: $e');
    }
  });
}