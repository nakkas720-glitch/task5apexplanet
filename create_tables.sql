CREATE DATABASE final_project_db;
USE final_project_db;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100) UNIQUE,
  password VARCHAR(255),
  role ENUM('admin', 'user') DEFAULT 'user'
);

CREATE TABLE posts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255),
  content TEXT
);

INSERT INTO users (name, email, password, role) VALUES
('Admin', 'admin@apex.com', MD5('Admin@123'), 'admin'),
('User', 'user@apex.com', MD5('User@123'), 'user');

INSERT INTO posts (title, content) VALUES
('CRUD Operations', 'Create, Read, Update, Delete functionality implemented.'),
('Search and Pagination', 'Added search and pagination features.'),
('Security Enhancements', 'Prepared statements and form validation added.'),
('Final Integration', 'All features integrated successfully.');
