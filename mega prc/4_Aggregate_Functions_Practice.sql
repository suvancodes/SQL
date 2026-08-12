SELECT * FROM `Employees`;

-- Count the total number of employees.

select COUNT(*) AS total_employees FROM `Employees`;

-- Count employees who have a manager.

SELECT COUNT(manager_id) FROM Employees;

-- Count employees in the IT department.
SELECT COUNT(*) FROM `Employees` WHERE department = 'IT';

-- Q4. Find the total salary paid to all employees.

SELECT SUM(salary) FROM `Employees`;

-- Find the lowest salary.
SELECT MIN(salary)
FROM Employees;

-- Q8. Find the salary difference between the highest and lowest paid employee.

SELECT MAX(salary) -  MIN(salary)
FROM Employees;


-- Find the total salary of IT employees.

SELECT SUM(salary) FROM `Employees` WHERE department = 'IT';


-- Find the total project budget.
SELECT SUM(budget)
FROM Projects;


-- Count employees earning more than the average salary.

SELECT * FROM `Employees` WHERE salary > (SELECT AVG(salary) FROM `Employees`);


-- Find the second highest salary (without window functions).

SELECT MAX(salary) FROM `Employees` WHERE salary < (SELECT MAX(salary) FROM `Employees`);