-- Active: 1771784571765@@127.0.0.1@3306@sql_prc

DROP TABLE IF EXISTS Student;
CREATE TABLE Student (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Marks INT,
    City VARCHAR(50)
);


INSERT INTO Student VALUES
(1, 'Rahul', 'CSE', 85, 'Kolkata'),
(2, 'Anita', 'ECE', 78, 'Delhi'),
(3, 'Sourav', 'CSE', 92, 'Mumbai'),
(4, 'Priya', 'ME', 67, 'Chennai'),
(5, 'Rohan', 'ECE', 88, 'Kolkata'),
(6, 'Sneha', 'CSE', 95, 'Delhi'),
(7, 'Karan', 'ME', 72, 'Mumbai'),
(8, 'Amit', 'ECE', 80, 'Chennai'),
(9, 'Anjali', 'CSE', 90, 'Kolkata')
;
-- a. Find students scoring more than 80
SELECT * FROM Student
WHERE Marks > 80;

-- b. Sort students by marks in descending order
SELECT * FROM Student
ORDER BY Marks DESC;

-- c. Find maximum and minimum marks
SELECT MAX(Marks) AS Maximum_Marks,
       MIN(Marks) AS Minimum_Marks
FROM Student;

-- d. Count total students who get marks more than 60
SELECT COUNT(*) AS Total_Students
FROM Student
WHERE Marks > 60;

-- e. Count total students who get marks more than average marks from their department
SELECT COUNT(*) AS Total_Students
FROM Student S1
WHERE Marks > (
    SELECT AVG(Marks)
    FROM Student S2
    WHERE S1.Department = S2.Department
);

-- f. Display departments having average marks greater than 75
SELECT Department, AVG(Marks) AS Average_Marks
FROM Student
GROUP BY Department
HAVING AVG(Marks) > 75;

-- g. Find students whose names start with 'A'
SELECT * FROM Student
WHERE Name LIKE 'A%'
;

-- h. Find students whose names end with 'A'
SELECT * FROM Student
WHERE Name LIKE '%A';

-- i. Display students belonging to Kolkata or Asansol
SELECT * FROM Student
WHERE City IN ('Kolkata', 'Asansol');

-- j. Update marks of Rahul to 90
UPDATE Student
SET Marks = 90
WHERE Name = 'Rahul';

-- k. Delete students scoring less than 40
DELETE FROM Student
WHERE Marks < 40;

-- l. Display students not belonging to Kolkata or Asansol
SELECT * FROM Student
WHERE City NOT IN ('Kolkata', 'Asansol');

-- m. Find students from the same department as Anita
SELECT * FROM Student
WHERE Department = (
    SELECT Department
    FROM Student
    WHERE Name = 'Anita'
);

-- n. Create Department table
DROP TABLE IF EXISTS Department;
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

-- Insert sample records
INSERT INTO Department VALUES
(101, 'CSE'),
(102, 'ECE'),
(103, 'ME');

-- Display all students even if department details are missing
SELECT Student.RollNo,
       Student.Name,
       Student.Department,
       Department.DepartmentID
FROM Student
LEFT JOIN Department
ON Student.Department = Department.DepartmentName;