import '../services/api_service.dart';
import '../models/property.dart';
import 'package:mongo_dart/mongo_dart.dart';

class DatabaseTest {
  static Future<void> testConnection() async {
    final apiService = ApiService();
    
    try {
      print('Testing Backend Service connection...');
      final isConnected = await apiService.testConnection();
      if (!isConnected) {
        throw Exception('Failed to connect to backend service');
      }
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

      print('\nProperty tests completed successfully!');
    } catch (e) {
      print('\nError during testing: $e');
      print('Stack trace:');
      print(e);
    }
  }

}

void main() async {
  await DatabaseTest.testConnection();
}
}