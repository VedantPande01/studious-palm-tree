-- Ques 3: In the student table :
-- a. Change the name of column "name" to "full_name".
-- b. Delete all the student who scored marks less than 80.
-- c. Delete the column for grades.

ALTER TABLE student
CHANGE COLUMN name full_name 
VARCHAR(50) NOT NULL;

DELETE student
WHERE marks <= 80;

ALTER TABLE student
DROP COLUMN grades;