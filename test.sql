-- Active: 1771784571765@@127.0.0.1@3306@demo
CREATE DATABASE IF NOT EXISTS demo;
USE demo;



CREATE TABLE employee_sales (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    salary INT,
    sales INT,
    joining_date DATE
);

INSERT INTO employee_sales VALUES
(1,'Rahul','IT','Delhi',50000,200,'2022-01-10'),
(2,'Amit','Sales','Mumbai',45000,350,'2021-03-15'),
(3,'Sneha','HR','Kolkata',40000,120,'2023-06-20'),
(4,'Neha','Sales','Delhi',48000,400,'2020-11-01'),
(5,'Ravi','IT','Bangalore',55000,180,'2019-07-12'),
(6,'Pooja','HR','Mumbai',42000,140,'2022-09-05'),
(7,'Ankit','Sales','Kolkata',46000,500,'2018-02-28'),
(8,'Suman','IT','Delhi',53000,210,'2021-12-19'),
(9,'Karan','Sales','Bangalore',47000,390,'2020-05-23'),
(10,'Priya','HR','Delhi',41000,160,'2023-01-14'),
(11,'Arjun','IT','Mumbai',60000,220,'2017-04-10'),
(12,'Ritu','Sales','Delhi',44000,310,'2022-08-08'),
(13,'Vikas','Sales','Mumbai',49000,280,'2019-10-30'),
(14,'Meena','HR','Bangalore',43000,130,'2021-06-16'),
(15,'Deepak','IT','Kolkata',52000,190,'2020-03-03');


SELECT * FROM employee_sales;

-- Show all employees.

SELECT emp_id FROM employee_sales;

-- Show only emp_name and salary.

SELECT emp_name,salary FROM employee_sales;

-- Find employees from Delhi.
SELECT emp_name FROM employee_sales WHERE city = 'Delhi';

-- Show employees with salary > 50000.
SELECT emp_name FROM employee_sales WHERE salary>50000;

-- Salary between 45000 and 55000.

SELECT emp_name FROM employee_sales WHERE salary BETWEEN 45000 AND 55000;

-- Total salary of all employees.
SELECT SUM(salary) AS total_salary FROM employee_sales;

-- Employees NOT from IT department.

SELECT emp_name as name FROM employee_sales where department != 'IT';

-- Average salary.
SELECT AVG(salary) as ave_sal FROM employee_sales;

-- max salary 
SELECT MAX(salary) as max_sal FROM employee_sales;

-- Count employees per department.
SELECT department, COUNT(*) AS employee_count FROM employee_sales GROUP BY department;

-- Total sales per city.
SELECT city, SUM(sales) AS total_sales FROM employee_sales GROUP BY city;