-- Create a table department
    CREATE TABLE department(
    id INT PRIMARY KEY,
    dept_name VARCHAR(50));


-- Create a table for the teachers
  CREATE TABLE teacher(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) 
    REFERENCES department(id)
    );
-- This two tables are connected by using foriegn key with the help of REFERENCE keyword which connects two tables
-- department table is parent table and teacher table is a child table they are connected to each other with the help of Foriegn Key.

-- Cascading in Foriegn Key
-- First we need to delete the table teacher as we havent mentioned the UPDATE and DELETE CASCADE on it then recreate the table by adding the cascade attributes.

CREATE TABLE teacher( 
    id INT PRIMARY KEY, 
    name VARCHAR(50), 
    dept_id INT, 
    FOREIGN KEY (dept_id) 
    REFERENCES department(id) 
    ON UPDATE CASCADE  
    ON DELETE CASCADE 
);

-- Inseting the data in department table
 INSERT INTO department
 VALUES 
 (101, "ENGLISH"),
 (102, "CSE"), 
 (103, "Maths"),
    (104, "Physics");

-- View the table
SELECT * FROM department;

-- Insert the values in the teacher value
 INSERT INTO teacher
    -> VALUES
    (101, "Adam", 102),
    (102, "Bob", 101),
     (103, "Casey", 104),
    (104, "Donald", 103),
    (105, "Mathew", 101);

-- View the table
SELECT * FROM teacher;

-- Update the table
UPDATE department  
SET id = 105 
WHERE id = 104;

-- view the table 
SELECT * FROM department;

-- view the table teacher where value is already updated automatically
SELECT * FROM teacher;

-- Update the table for the department name

UPDATE department
SET dept_name = "CS" 
WHERE id = 102;

-- view the table
SELECT * FROM department;