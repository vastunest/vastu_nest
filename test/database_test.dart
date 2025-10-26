import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/database/database_test.dart';

void main() async {
  try {
    // Load environment variables
    await dotenv.load(fileName: ".env");
    
    // Run database tests
    await DatabaseTest.testConnection();
  } catch (e) {
    print('Error: $e');
  }
}