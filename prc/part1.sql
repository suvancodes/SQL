-- Active: 1771784571765@@127.0.0.1@3306@sql_prc
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

INSERT INTO employees VALUES
(1, 'Amit', 25, 'IT', 50000, 'Kolkata'),
(2, 'Rahul', 30, 'HR', 40000, 'Delhi'),
(3, 'Sneha', 28, 'IT', 60000, 'Mumbai'),
(4, 'Priya', 35, 'Finance', 70000, 'Kolkata'),
(5, 'Arjun', 26, 'IT', 45000, 'Bangalore'),
(6, 'Neha', 32, 'HR', 48000, 'Delhi'),
(7, 'Karan', 29, 'Finance', 52000, 'Mumbai'),
(8, 'Riya', 24, 'IT', 39000, 'Kolkata');

-- Show employees from IT department
SELECT name FROM employees WHERE department = 'IT';

-- Show employees from Kolkata
SELECT name FROM employees WHERE city= 'Kolkata';

-- Find employees from IT in Kolkata with salary > 40,000
SELECT name FROM employees WHERE department = 'IT' AND city = 'Kolkata' AND salary > 40000;

-- Find employees not in IT and earning less than 50,000
SELECT * FROM employees WHERE department != 'IT' AND salary<50000;

-- Find employees whose name contains 'a'
SELECT name FROM employees WHERE name LIKE '%a%';
DROP TABLE employees;