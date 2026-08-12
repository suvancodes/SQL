
-- LAG() -> lets you look at a previous row without using a self-join.

SELECT * FROM `Employees`;
-- Display each employee's salary along with the previous employee's salary when employees are ordered from lowest to highest salary.
select emp_name, salary,
LAG(salary) OVER(ORDER BY salary) AS previous_salary
FROM `Employees`;


-- Find the difference between an employee's salary and the previous employee's salary when ordered by salary.
SELECT emp_name, salary,
LAG(salary) OVER(ORDER BY salary ) AS prev_salary,
salary - LAG(salary) OVER(ORDER BY salary) as diff_salary
FROM `Employees`;

-- For each department, display every employee's salary and the previous salary within that department.
select emp_name, salary,
LAG(salary) OVER(PARTITION BY department ORDER BY salary) AS previous_dept_salary
FROM `Employees`;


-- Display each employee and the name of the employee hired immediately before them.

SELECT emp_name,LAG(emp_name) OVER(ORDER BY hire_date) AS be_emp FROM `Employees`;








-- LEAD() -> If LAG() looks backward, LEAD() looks forward.

-- Display each employee's salary along with the salary of the next employee when employees are ordered by salary.
SELECT
    emp_name,
    salary,
    LEAD(salary) OVER(
        ORDER BY salary
    ) AS next_salary
FROM Employees;

-- Calculate the difference between the next employee's salary and the current employee's salary.

SELECT
    emp_name,
    salary,
    LEAD(salary) OVER(
        ORDER BY salary
    ) AS next_salary,

    LEAD(salary) OVER(
        ORDER BY salary
    ) - salary AS salary_difference

FROM Employees;







-- FIRST_VALUE() -> returns the value from the first row of the window.

-- Display each employee's salary along with the lowest salary in the company
SELECT emp_name,salary, FIRST_VALUE(salary) OVER (ORDER BY salary) AS lowest_salary
FROM Employees;


SELECT
    emp_name,
    salary,

    NTH_VALUE(salary, 2) OVER(
        ORDER BY salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS second_highest_salary

FROM Employees;

-- Display each employee's salary and the cumulative salary total ordered by salary.
SELECT
    emp_name,
    salary,
    SUM(salary) OVER(
        ORDER BY salary
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM Employees;


-- Calculate the cumulative salary within each department, ordered from lowest to highest salary.
SELECT
    emp_name,
    department,
    salary,

    SUM(salary) OVER(
        PARTITION BY department
        ORDER BY salary
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS dept_running_total

FROM Employees;


-- Calculate the running average salary ordered by salary.
SELECT emp_name, salary, AVG(salary) OVER(ORDER BY salary ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW) AS running_avg FROM `Employees`;


-- Display each employee's salary and the highest salary encountered so far when employees are ordered by salary.
SELECT emp_name, salary, MAX(salary) OVER(ORDER BY salary ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_max
FROM `Employees`;

-- Display each employee's salary and the lowest salary encountered so far when employees are ordered by salary.

SELECT emp_name, salary, 
MIN(salary) OVER(ORDER BY salary ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
AS running_min
FROM `Employees`;

-- Calculate the three-row moving average of employee salaries when employees are ordered by salary.
SELECT emp_name,salary, AVG(salary) OVER(ORDER BY salary ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS 3_avg
FROM `Employees`;


-- Calculate the sum of the current employee's salary and the salaries of the previous two employees when ordered by salary.

SELECT emp_name,salary, SUM(salary) OVER(ORDER BY salary ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS sum_of_3_emp
FROM `Employees`;