
DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    age INT,
    salary INT,
    department VARCHAR(100)
);

-- Insert 15 tuples
INSERT INTO employee (employee_id, employee_name, age, salary, department) VALUES
(1, 'Aarav', 24, 42000, 'HR'),
(2, 'Diya', 29, 55000, 'IT'),
(3, 'Rohan', 31, 67000, 'Finance'),
(4, 'Isha', 27, 48000, 'Marketing'),
(5, 'Kabir', 35, 75000, 'IT'),
(6, 'Meera', 26, 51000, 'Sales'),
(7, 'Arjun', 30, 46000, 'HR'),
(8, 'Nisha', 33, 82000, 'Finance'),
(9, 'Vikram', 28, 39000, 'Support'),
(10, 'Pooja', 32, 59000, 'Marketing'),
(11, 'Sameer', 25, 53000, 'IT'),
(12, 'Ananya', 34, 91000, 'Management'),
(13, 'Rahul', 29, 47000, 'Sales'),
(14, 'Sneha', 31, 61000, 'Support'),
(15, 'Karan', 36, 88000, 'Management');

--  Names of employees earning more than 50,000
SELECT employee_name
FROM employee
WHERE salary > 50000;

--  Average salary of employees
SELECT AVG(salary) AS average_salary
FROM employee;

--  Employee(s) with maximum salary
SELECT employee_id, employee_name, salary
FROM employee
WHERE salary = (SELECT MAX(salary) FROM employee);