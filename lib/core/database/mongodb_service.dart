import 'package:mongo_dart/mongo_dart.dart';
import '../config/environment.dart';

class MongoDBService {
  late Db _db;
  bool _isConnected = false;
  
  // Singleton pattern
  static final MongoDBService _instance = MongoDBService._internal();
  
  factory MongoDBService() {
    return _instance;
  }
  
  MongoDBService._internal() {
    _db = Db(Environment.mongoDbUrl);
  }
  
  Future<void> connect() async {
    if (_isConnected) {
      return;
    }

    try {
      await _db.open();
      _isConnected = true;
      print('Connected to MongoDB!');
      
      // Verify connection by pinging the database
      await _db.collection('system.version').find().toList();
    } catch (e) {
      _isConnected = false;
      print('Error connecting to MongoDB: $e');
      if (e.toString().contains('authentication failed')) {
        throw Exception('MongoDB authentication failed. Please check your credentials.');
      } else if (e.toString().contains('connection failed')) {
        throw Exception('Could not connect to MongoDB. Please check your internet connection and MongoDB URL.');
      }
      rethrow;
    }
  }
  
  Future<void> close() async {
    if (_isConnected) {
      await _db.close();
      _isConnected = false;
      print('Disconnected from MongoDB');
    }
  }
  
  bool get isConnected => _isConnected;
  
  // Properties Collection Methods
  Future<List<Map<String, dynamic>>> getProperties() async {
    try {
      final collection = _db.collection('properties');
      final properties = await collection.find().toList();
      return properties;
    } catch (e) {
      print('Error fetching properties: $e');
      return [];
    }
  }
  
  Future<Map<String, dynamic>?> getPropertyById(String id) async {
    try {
      final collection = _db.collection('properties');
      final property = await collection.findOne(where.id(ObjectId.fromHexString(id)));
      return property;
    } catch (e) {
      print('Error fetching property: $e');
      return null;
    }
  }
  
  Future<void> addProperty(Map<String, dynamic> property) async {
    try {
      final collection = _db.collection('properties');
      await collection.insert(property);
    } catch (e) {
      print('Error adding property: $e');
      rethrow;
    }
  }
  
  // Features Collection Methods
  Future<List<Map<String, dynamic>>> getFeatures() async {
    try {
      final collection = _db.collection('features');
      final features = await collection.find().toList();
      return features;
    } catch (e) {
      print('Error fetching features: $e');
      return [];
    }
  }
}