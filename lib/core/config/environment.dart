class Environment {
  static const String mongoDbUrl = String.fromEnvironment(
    'MONGODB_URL',
    defaultValue: 'mongodb+srv://<username>:<password>@<cluster>.mongodb.net/<database>?retryWrites=true&w=majority'
  );
  
  static bool isProduction = const bool.fromEnvironment(
    'dart.vm.product',
    defaultValue: false,
  );
  
  static String get databaseName => isProduction ? 'vastu_nest_prod' : 'vastu_nest_dev';
}