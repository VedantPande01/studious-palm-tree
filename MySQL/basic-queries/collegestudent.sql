-- Create a database
CREATE DATABASE college;

-- Use the created database
USE college;


-- Create table
CREATE TABLE student(
    rollno INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
    );

-- To see the values in table without inserting anything
SHOW TABLES;

-- Insert values
INSERT INTO student VALUES 
(101, 'Adam', 87, "B", "Pune"), 
(102, 'Sam', 76, "C", "Mumbai"), 
(103, 'Sawano', 67, "D", "Delhi"),  
(104, 'Lionel', 98, "O", "Rosario");

-- to see the table
SELECT * FROM student;

-- Inserting values in another way
INSERT INTO student VALUES (105, 'Pedri', 87, "A", "Barcelona");

-- Output of the table
+--------+---------+-------+-------+-----------+
| rollno | name    | marks | grade | city      |
+--------+---------+-------+-------+-----------+
|    101 | Adam    |    87 | B     | Pune      |
|    102 | Sam     |    76 | C     | Mumbai    |
|    103 | Sawano  |    67 | D     | Delhi     |
|    104 | Lionel  |    98 | O     | Rosario   |
|    105 | Pedri   |    87 | A     | Barcelona |
|    106 | Halland |    90 | A     | Oslo      |
|    107 | Halland |    96 | A     | Paris     |
|    108 | Rodri   |    96 | A     | Madrid    |
+--------+---------+-------+-------+-----------+

SELECT DISTINCT city FROM student;


-- WHERE Clause

-- AND Operator
SELECT * FROM student WHERE marks > 80 AND city = "Madrid";

-- OR Operator
SELECT * FROM student WHERE marks > 80 OR city = "Madrid";

-- BETWEEN Operator
SELECT * FROM student WHERE marks BETWEEN 80 AND 90;

-- IN Operator
SELECT * FROM student WHERE city IN ("Delhi", "Mumbai");

-- NOT Operator
SELECT * FROM student WHERE city NOT IN ("Delhi", "Mumbai");


-- LIMIT Clause
SELECT * FROM student LIMIT 3;
-- Output
+--------+--------+-------+-------+--------+
| rollno | name   | marks | grade | city   |
+--------+--------+-------+-------+--------+
|    101 | Adam   |    87 | B     | Pune   |
|    102 | Sam    |    76 | C     | Mumbai |
|    103 | Sawano |    67 | D     | Delhi  |
+--------+--------+-------+-------+--------+

-- LIMIT with WHERE Clause
SELECT * FROM student WHERE marks > 90 LIMIT 3;
--  Output
+--------+---------+-------+-------+---------+
| rollno | name    | marks | grade | city    |
+--------+---------+-------+-------+---------+
|    104 | Lionel  |    98 | O     | Rosario |
|    107 | Halland |    96 | A     | Paris   |
|    108 | Rodri   |    96 | A     | Madrid  |
+--------+---------+-------+-------+---------+

-- ORDER BY Clause
SELECT * FROM student 
ORDER BY city ASC;
-- Output
+--------+---------+-------+-------+-----------+
| rollno | name    | marks | grade | city      |
+--------+---------+-------+-------+-----------+
|    105 | Pedri   |    87 | A     | Barcelona |
|    109 | Olmo    |    96 | A     | Barcelona |
|    110 | Gavi    |    96 | A     | Barcelona |
|    103 | Sawano  |    67 | D     | Delhi     |
|    108 | Rodri   |    96 | A     | Madrid    |
|    102 | Sam     |    76 | C     | Mumbai    |
|    106 | Halland |    90 | A     | Oslo      |
|    107 | Halland |    96 | A     | Paris     |
|    101 | Adam    |    87 | B     | Pune      |
|    104 | Lionel  |    98 | O     | Rosario   |
+--------+---------+-------+-------+-----------+

-- Aggregrate functions
-- - MAX(), MIN(), AVG(), SUM(), COUNT() and more
SELECT MAX(marks) FROM student;

-- Output
+------------+
| MAX(marks) |
+------------+
|         98 |
+------------+


-- GROUP BY Clause
SELECT city, COUNT(name) FROM student GROUP BY city;

-- Output
+-----------+-------------+
| city      | COUNT(name) |
+-----------+-------------+
| Pune      |           1 |
| Mumbai    |           1 |
| Delhi     |           1 |
| Rosario   |           1 |
| Barcelona |           3 |
| Oslo      |           1 |
| Paris     |           1 |
| Madrid    |           1 |
+-----------+-------------+

-- HAVING Clause
SELECT COUNT(name), city
FROM student
GROUP BY city
HAVING MAX(marks) > 90;

+-------------+-----------+
| COUNT(name) | city      |
+-------------+-----------+
|           1 | Rosario   |
|           3 | Barcelona |
|           1 | Paris     |
|           1 | Madrid    |
+-------------+-----------+


-- General order
SELECT city 
FROM student 
WHERE grade="A" 
GROUP BY city 
HAVING MAX(marks) >= 90
ORDER BY city ASC;

--  Output
+-----------+
| city      |
+-----------+
| Barcelona |
| Madrid    |
| Oslo      |
| Paris     |
+-----------+