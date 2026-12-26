-- Create a new database named payment_method
CREATE DATABASE payment_method;

-- Switch the active session to payment_method
USE payment_method;

-- Create the payment table with customer_id as primary key and NOT NULL columns
CREATE TABLE payment(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(10) NOT NULL,
mode VARCHAR(13) NOT NULL, 
city VARCHAR(10) NOT NULL
);

-- List tables in the current database
SHOW TABLES;

-- Insert one payment row in positional column order
INSERT INTO payment VALUES  (101, 'Oliva', "Net-Banking", "Portland");

-- Insert four additional payment rows in positional column order
INSERT INTO payment VALUES 
(107, 'Ava', "Credit Card", "Boston"),
(108, 'Laucas', "Credit Card", "Nashiville"),
(109, 'Isabella', "Debit Card", "Boston"),
(110, 'Jakson', "Net-Banking", "Minneapoli");

-- Select all columns and rows from payment
SELECT * FROM payment;

-- Group rows by mode and count non-null customer_name entries per mode
SELECT mode, COUNT(customer_name) FROM payment GROUP BY mode;
