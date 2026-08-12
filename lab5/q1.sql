-- Create Department Table
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Create Employee Table with Foreign Key
CREATE TABLE Student (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- Insert into Department
INSERT INTO Department VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

-- Insert into Employee
INSERT INTO Student VALUES
(101, 'Rahul', 1),
(102, 'Amit', 2),
(103, 'Sonia', 3);

-- Display Employee with Department Name
SELECT 
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM Student e
JOIN Department d
ON e.dept_id = d.dept_id;