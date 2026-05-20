// server.js
// Main Express server entry point

const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 5000;

// ─── MIDDLEWARE ───────────────────────────────────────────────

// Enable CORS so React frontend (port 5173) can talk to this backend (port 5000)
app.use(cors({
origin: ['http://localhost:5173', 'http://localhost:5174', 'http://localhost:3000'],  methods: ['GET', 'POST', 'PUT', 'DELETE'],
  allowedHeaders: ['Content-Type', 'Authorization']
}));

// Parse JSON request bodies
app.use(express.json());

// Parse URL-encoded request bodies (for form submissions)
app.use(express.urlencoded({ extended: true }));

// ─── ROUTES ───────────────────────────────────────────────────

const authRoutes = require('./routes/authRoutes');
const userRoutes = require('./routes/userRoutes');
const taskRoutes = require('./routes/taskRoutes');

// Mount routes at their base paths
app.use('/api/auth', authRoutes);
app.use('/api/users', userRoutes);
app.use('/api/tasks', taskRoutes);

// ─── ROOT HEALTH CHECK ─────────────────────────────────────────
app.get('/', (req, res) => {
  res.json({ 
    message: '🚀 Student Task Management API is running!',
    version: '1.0.0',
    endpoints: {
      auth: '/api/auth',
      users: '/api/users',
      tasks: '/api/tasks'
    }
  });
});

// ─── 404 HANDLER ──────────────────────────────────────────────
app.use((req, res) => {
  res.status(404).json({ message: 'Route not found.' });
});

// ─── GLOBAL ERROR HANDLER ─────────────────────────────────────
app.use((err, req, res, next) => {
  console.error('Unhandled error:', err);
  res.status(500).json({ message: 'Internal server error.' });
});

// ─── START SERVER ──────────────────────────────────────────────
app.listen(PORT, () => {
  console.log('');
  console.log('========================================');
  console.log(`  🚀 Server running on port ${PORT}`);
  console.log(`  📡 API URL: http://localhost:${PORT}`);
  console.log(`  🌐 Frontend: http://localhost:5173`);
  console.log('========================================');
  console.log('');
});
