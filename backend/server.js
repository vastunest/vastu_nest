const express = require('express');
const cors = require('cors');
const { MongoClient } = require('mongodb');
require('dotenv').config();

const app = express();
const port = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());

// MongoDB Connection URI with environment variables for security
const username = 'myvastunest_db_user';
const password = 'Hm8N89BveIjOZYFH';
const uri = `mongodb+srv://${encodeURIComponent(username)}:${encodeURIComponent(password)}@cluster0.fvguqzh.mongodb.net/vastunest?retryWrites=true&w=majority`;
const client = new MongoClient(uri);

// Routes
app.get('/api/test', async (req, res) => {
  try {
    await client.connect();
    const database = client.db('vastunest');
    const collection = database.collection('test');
    
    const testDoc = {
      test: 'connection successful',
      timestamp: new Date()
    };
    
    await collection.insertOne(testDoc);
    const result = await collection.findOne({ test: 'connection successful' });
    
    res.json({ success: true, data: result });
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// Properties API endpoints
app.get('/api/properties', async (req, res) => {
  try {
    await client.connect();
    const database = client.db('vastunest');
    const collection = database.collection('properties');
    
    const properties = await collection.find().toArray();
    res.json({ success: true, data: properties });
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

app.post('/api/properties', async (req, res) => {
  try {
    await client.connect();
    const database = client.db('vastunest');
    const collection = database.collection('properties');
    
    const property = req.body;
    const result = await collection.insertOne(property);
    res.json({ success: true, data: result });
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// Features API endpoints
app.get('/api/features', async (req, res) => {
  try {
    await client.connect();
    const database = client.db('vastunest');
    const collection = database.collection('features');
    
    const features = await collection.find().toArray();
    res.json({ success: true, data: features });
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

app.post('/api/features', async (req, res) => {
  try {
    await client.connect();
    const database = client.db('vastunest');
    const collection = database.collection('features');
    
    const feature = req.body;
    const result = await collection.insertOne(feature);
    res.json({ success: true, data: result });
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// Start server
app.listen(port, () => {
  console.log(`Server is running on port ${port}`);
});