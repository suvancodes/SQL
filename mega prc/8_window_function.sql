-- Show every employee along with the company's average salary.
SELECT emp_name, salary, AVG(salary) OVER() AS avg_salary
FROM Employees;


-- Display highest salary beside every employee.

SELECT emp_name, salary, max(salary) OVER() as max_salary 
FROM `Employees`;

-- Total Number of Employees beside every employee.

SELECT emp_name,COUNT(*) OVER() AS to_emp
FROM `Employees`;


-- How much above or below average is each employee?

SELECT emp_name, salary,
AVG(salary) OVER() as avg_salary,
(salary - AVG(salary) OVER()) as difference 
FROM `Employees`;









-- PARTITION BY

-- Department Average Salary

SELECT emp_name, department, salary,
AVG(salary) OVER(PARTITION BY Department) AS dept_avg
FROM `Employees`;


-- Department Maximum Salary
SELECT emp_name, department, salary,
MAX(salary) OVER(PARTITION BY department) as max_dept
FROM `Employees`;


-- Display each employee's name, salary, and running total of salaries ordered by salary.

SELECT emp_name, salary,
SUM(salary) OVER(ORDER BY salary) as running_total
FROM `Employees`;


-- Display the running average salary ordered by salary.
SELECT emp_name, salary,
AVG(salary) OVER(ORDER BY salary) AS running_avg
FROM `Employees`;

-- Display the running count of employees ordered by salary.

SELECT
    emp_name,
    salary,
    COUNT(*) OVER(ORDER BY salary) AS running_count
FROM Employees;




-- ROW_NUMBER()

-- Display employees ranked from highest salary to lowest salary using ROW_NUMBER().

SELECT emp_name, salary, ROW_NUMBER() OVER(ORDER BY salary DESC) AS s_rank 
FROM `Employees`;

-- Assign row numbers separately for each department based on highest salary.

SELECT emp_name,
salary,
department,
ROW_NUMBER() OVER(PARTITION BY department ORDER BY salary)
FROM `Employees`;







-- RANK() -> If two or more rows have the same value, they get the same rank, and the next rank is skipped.

-- Display employee salary ranks using RANK().

SELECT
    emp_name,
    salary,
    RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM Employees;

-- Display department-wise salary rank using RANK().
SELECT emp_name,
    salary,
    RANK() OVER(PARTITION BY department ORDER BY salary) AS dept_rank
    FROM `Employees`;







-- DENSE_RANK() -> If two or more rows have the same value, they get the same rank, but no rank is skipped.

-- Display dense salary ranks for all employees.
select emp_name, salary, DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_dense_rank
from Employees;










-- NTILE() ->  Splits rows into equal groups.

-- NTILE(4) -> Means divide rows into 4 groups (quartiles).
SELECT emp_name,salary,NTILE(4) OVER(ORDER BY salary DESC) as group_s
FROM `Employees`;








-- question on part 2

-- Find the highest-paid employee in each department.
SELECT emp_name,
       salary,
       department,
       DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS dept_rank
FROM (
    SELECT emp_name,
           salary,
           department,
           DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS dept_rank
    FROM Employees
) AS t
WHERE dept_rank = 1;
-- Find the second highest-paid employee in each department.
SELECT *,DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS dept_rank

        FROM (
            SELECT *,DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS dept_rank
           FROM `Employees`
           ) AS t
           WHERE dept_rank = 2;

-- Find the top 2 highest-paid employees from each department.
SELECT *,DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS dept_rank

        FROM (
            SELECT *,DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS dept_rank
           FROM `Employees`
           ) AS t
           WHERE dept_rank <= 2;


-- Find the lowest-paid employee from each department using ROW_NUMBER().

SELECT emp_name, salary, department,
DENSE_RANK() OVER(PARTITION BY department ORDER BY salary) AS dept_rank
FROM(
    SELECT emp_name, salary, department,
    DENSE_RANK() OVER(PARTITION BY department ORDER BY salary) AS dept_rank
    FROM `Employees`

    )AS t
    WHERE dept_rank = 1;

