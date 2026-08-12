
SELECT * FROM Employees;
-- Count employees in each department
SELECT department, COUNT(*) AS employee_count
FROM Employees
GROUP BY department;


-- Find total salary of each department.

SELECT department, SUM(salary) AS total_salary
FROM Employees GROUP BY department;


-- Find average salary of each department.
SELECT department, AVG(salary) AS avg_salary 
FROM `Employees` GROUP BY department;

-- Find highest salary in each department.
SELECT department, MAX(salary) AS avg_salary 
FROM `Employees` GROUP BY department;

-- Count employees under each manager.

SELECT manager_id,COUNT(*) FROM `Employees` WHERE manager_id IS NOT NULL
GROUP BY manager_id;

-- Find departments and total salaries, sorted by total salary.
SELECT department,SUM(salary) as total_salary FROM `Employees`
GROUP BY department ORDER BY total_salary;

-- Count employees hired each year.
SELECT YEAR(hire_date) as years,COUNT(*) FROM `Employees`
GROUP BY years;