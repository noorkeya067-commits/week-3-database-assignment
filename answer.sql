
-- WEEK 3 DATABASE ASSIGNMENT
-- Database: sales

-- QUESTION 1: Create the student table
-- Reset the assignment table so the script can be run again
DROP TABLE IF EXISTS student;

CREATE TABLE student (
    id INT PRIMARY KEY,
    fullName VARCHAR(100),
    age INT
) ENGINE=InnoDB;

-- QUESTION 2 AND QUESTION 3:
-- Use a transaction to insert and update records

START TRANSACTION;

-- QUESTION 2: Insert at least 3 records
INSERT INTO student (id, fullName, age)
VALUES
    (1, 'John Doe', 18),
    (2, 'Mary Smith', 19),
    (3, 'Peter James', 21);

-- QUESTION 3: Update the age of student with ID 2
UPDATE student
SET age = 20
WHERE id = 2;

-- Save all transaction changes
COMMIT;

-- VERIFY THE RECORDS
SELECT * FROM student;

-- AGGREGATE FUNCTION 1: Count total students
SELECT COUNT(*) AS total_students
FROM student;

-- AGGREGATE FUNCTION 2: Calculate average student age
SELECT AVG(age) AS average_age
FROM student;
