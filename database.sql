-- ============================================================
-- Student Task Management System - Database Setup
-- Run this file in MySQL Workbench or MySQL CLI
-- ============================================================

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS student_task_management;

-- Step 2: Select the database
USE student_task_management;

-- Step 3: Create users table
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin', 'user') DEFAULT 'user',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Step 4: Create tasks table
CREATE TABLE IF NOT EXISTS tasks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  description TEXT,
  status ENUM('pending', 'in_progress', 'completed') DEFAULT 'pending',
  assigned_to INT,
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (assigned_to) REFERENCES users(id) ON DELETE SET NULL,
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================================
-- Step 5: Insert a default Admin user
-- Password is: Admin@123 (already hashed with bcryptjs)
-- You can change this password later via the app
-- ============================================================
INSERT INTO users (name, email, password, role) VALUES (
  'Super Admin',
  'admin@taskmanager.com',
  '$2b$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
  'admin'
);

-- NOTE: The hash above is for password: 'Admin@123'
-- To generate your own hash, use bcryptjs in Node.js:
-- const bcrypt = require('bcryptjs');
-- const hash = await bcrypt.hash('YourPassword', 10);

-- ============================================================
-- Verification Queries (run these to check everything is set up)
-- ============================================================
-- SHOW TABLES;
-- DESCRIBE users;
-- DESCRIBE tasks;
-- SELECT id, name, email, role FROM users;
