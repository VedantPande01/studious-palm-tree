-- Create a new database named college
CREATE DATABASE college;

-- Switch the active session to the college database
USE college;

-- Create the student table with rollno as primary key and NOT NULL constraints on name and marks
CREATE TABLE student(
    rollno INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

-- List all tables in the current database (does not show table rows)
SHOW TABLES;

-- Insert four student rows in positional column order
INSERT INTO student VALUES 
(101, 'Adam', 87, "B", "Pune"), 
(102, 'Sam', 76, "C", "Mumbai"), 
(103, 'Sawano', 67, "D", "Delhi"),  
(104, 'Lionel', 98, "O", "Rosario");

-- Select all columns and all rows from student
SELECT * FROM student;

-- Insert one more student row in positional column order
INSERT INTO student VALUES (105, 'Pedri', 87, "A", "Barcelona");

-- Return unique city values from student
SELECT DISTINCT city FROM student;

-- Filter rows where marks are greater than 80 AND city is Madrid
SELECT * FROM student WHERE marks > 80 AND city = "Madrid";

-- Filter rows where marks are greater than 80 OR city is Madrid
SELECT * FROM student WHERE marks > 80 OR city = "Madrid";

-- Filter rows where marks fall within 80 to 90 (inclusive)
SELECT * FROM student WHERE marks BETWEEN 80 AND 90;

-- Filter rows where city matches Delhi or Mumbai
SELECT * FROM student WHERE city IN ("Delhi", "Mumbai");

-- Filter rows where city does not match Delhi or Mumbai
SELECT * FROM student WHERE city NOT IN ("Delhi", "Mumbai");

-- Return only the first 3 matching rows
SELECT * FROM student LIMIT 3;

-- Filter by marks > 90 first, then cap the result at 3 rows
SELECT * FROM student WHERE marks > 90 LIMIT 3;

-- Sort rows by city in ascending alphabetical order
SELECT * FROM student 
ORDER BY city ASC;

-- Return the highest value in the marks column
SELECT MAX(marks) FROM student;

-- Group rows by city and count non-null name values per group
SELECT city, COUNT(name) FROM student GROUP BY city;

-- Group by city and keep only groups whose highest marks exceed 90
SELECT COUNT(name), city
FROM student
GROUP BY city
HAVING MAX(marks) > 90;

-- Filter grade A rows, group by city, keep groups with max marks >= 90, and sort by city ascending
SELECT city 
FROM student 
WHERE grade="A" 
GROUP BY city 
HAVING MAX(marks) >= 90
ORDER BY city ASC;

-- Change grade from A to O for matching rows
UPDATE student
SET grade ="O"
WHERE grade ="A";

-- Set grade to B for rows with marks between 80 and 90 inclusive
UPDATE student
SET grade = 'B'
WHERE marks BETWEEN 80 AND 90;

-- Update marks to 80 for rollno 103
UPDATE student SET marks = 80 WHERE rollno = 103;

-- Overwrite grade to C for all rows with marks >= 80
UPDATE student SET grade="C" WHERE marks >=80;

-- Conditionally update grade using CASE expressions for rows with marks > 80
UPDATE student
SET grade = CASE
WHEN marks >= 95 THEN 'O'
WHEN marks >= 90 THEN 'A'
WHEN marks >= 85 THEN 'B'
WHEN marks >= 80 THEN 'C'
WHEN marks >= 70 THEN 'D'
ELSE 'F'
END
WHERE marks > 80;

-- Add 1 to marks for every row in student
UPDATE student
SET marks = marks + 1;

