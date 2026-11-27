
-- WEEK 3 DATABASE ASSIGNMENT
-- Database: sales

-- QUESTION 1: Create the student table
CREATE TABLE student (
    id INT PRIMARY KEY,
    fullName VARCHAR(100),
    age INT
);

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

-- Verify the records
SELECT * FROM student;
