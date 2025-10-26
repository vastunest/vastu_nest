const { MongoClient } = require('mongodb');

async function testConnection() {
  const username = 'myvastunest_db_user';
  const password = 'Hm8N89BveIjOZYFH';
  const uri = `mongodb+srv://${encodeURIComponent(username)}:${encodeURIComponent(password)}@cluster0.fvguqzh.mongodb.net/vastunest?retryWrites=true&w=majority`;
  
  console.log('Testing MongoDB connection...');
  
  try {
    const client = new MongoClient(uri);
    await client.connect();
    console.log('Successfully connected to MongoDB!');
    
    const database = client.db('vastunest');
    const collection = database.collection('test');
    
    const testDoc = { test: 'connection successful', timestamp: new Date() };
    const result = await collection.insertOne(testDoc);
    console.log('Test document inserted:', result);
    
    const foundDoc = await collection.findOne({ test: 'connection successful' });
    console.log('Found test document:', foundDoc);
    
    await client.close();
    console.log('Connection closed successfully');
  } catch (error) {
    console.error('Error connecting to MongoDB:', error);
  }
}

testConnection();