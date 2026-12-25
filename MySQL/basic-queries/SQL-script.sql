-- Create the database
CREATE DATABASE startersql;

-- Switch to it
USE startersql;

-- Create the users table
-- Data types: INT, VARCHAR, ENUM, DATE, TIMESTAMP
-- Constraints: AUTO_INCREMENT PRIMARY KEY, NOT NULL, UNIQUE, DEFAULT CURRENT_TIMESTAMP
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- To view the table we created 
SELECT * FROM users;

-- Drop the database (uncomment when you actually want to delete it)
-- DROP DATABASE startersql;


-- To insert the values into table
INSERT INTO users VALUES (1, "Vedant", "vedantpande01@goofle.com",'Male', 2004-2-29);

-- To see how many database we have on MySQL
SHOW DATABASES;

-- To see only your own databases
SHOW DATABASES WHERE `Database` NOT IN ('information_schema','mysql','performance_schema','sys');

-- To see the which database we are currently working 
SELECT DATABASE(); 

-- To count how many you created
SELECT COUNT(*) AS user_dbs
FROM information_schema.SCHEMATA
WHERE SCHEMA_NAME NOT IN ('information_schema','mysql','performance_schema','sys');