-- Create a new database named startersql
CREATE DATABASE startersql;

-- Switch the active session to startersql
USE startersql;

-- Create the users table with auto-increment primary key, unique email, ENUM gender, date, and timestamp default
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Select all columns and rows from users
SELECT * FROM users;

-- Delete the startersql database and all its objects (commented out to prevent accidental deletion)
-- DROP DATABASE startersql;

-- Insert one row into users in positional column order
INSERT INTO users VALUES (1, "Vedant", "vedantpande01@goofle.com",'Male', 2004-2-29);

-- List all databases visible to the current MySQL user
SHOW DATABASES;

-- List databases excluding MySQL's built-in system schemas
SHOW DATABASES WHERE `Database` NOT IN ('information_schema','mysql','performance_schema','sys');

-- Return the name of the currently selected database
SELECT DATABASE(); 

-- Count databases in INFORMATION_SCHEMA excluding built-in system schemas
SELECT COUNT(*) AS user_dbs
FROM information_schema.SCHEMATA
WHERE SCHEMA_NAME NOT IN ('information_schema','mysql','performance_schema','sys');
