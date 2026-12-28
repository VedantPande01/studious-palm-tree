CREATE DATABASE UNIVERSITY;

USE UNIVERSITY;

CREATE TABLE student(
student_id INT PRIMARY KEY,
full_name VARCHAR(50));

INSERT INTO student 
VALUES 
(101, "ADAM"), 
(102, "BOB"), 
(103, "CASEY")
(105, "Mathew");

SELECT * FROM student;

CREATE TABLE courses(
student_id INT PRIMARY KEY, 
course VARCHAR(10));

INSERT INTO student 
(student_id, course) 
VALUES 
(101, "ENG"),
(102, "MATH"),
(103, "CS"),
(104, "STATISTICS");

SELECT * FROM courses;

SELECT *
FROM student
INNER JOIN courses
ON student.student_id = courses.student_id;

SELECT *
FROM student AS t1
LEFT JOIN courses AS t2
ON t1.student_id = t2.student_id;

SELECT *
FROM student AS t1
RIGHT JOIN courses AS t2
ON t1.student_id = t2.student_id;

SELECT * FROM student AS t1
LEFT JOIN courses AS t2
ON t1.student_id = t2.student_id
UNION 
SELECT * FROM student AS t1
RIGHT JOIN courses AS t2
ON t1.student_id = t2.student_id;