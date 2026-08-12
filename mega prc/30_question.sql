-- Your Employees table has 10 employees:
select * from Employees ORDER BY salary LIMIT 10;

-- Display every employee, their department, salary, and project name if they have a project.
SELECT e.emp_name,e.department,e.salary,p.project_name,p.budget
from `Employees` e  JOIN `Projects` p ON e.emp_id = p.emp_id;

-- Rank all projects from highest budget to lowest budget.

SELECT project_name,budget, RANK() OVER(ORDER BY budget DESC) as p_Rank FROM `Projects`;

-- Display each employee's name, department, salary, project name, and salary rank within their department.

SELECT e.emp_name,e.salary,e.department,e.salary,p.project_name,
RANK() OVER(PARTITION BY e.department ORDER BY e.salary) FROM `Employees` e
LEFT JOIN `Projects` p ON e.emp_id = p.emp_id;

-- Find the top 2 highest-paid employees from every department.
SELECT emp_name,department,salary, RANK() OVER(PARTITION BY department ORDER BY salary) as rn
FROM (
    SELECT emp_name,department,salary, RANK() OVER(PARTITION BY department ORDER BY salary) as rn
    FROM `Employees`
) AS t
WHERE rn<=2;

-- Find employees whose salary belongs to the top 2 distinct salary levels within their department.

SELECT emp_name,salary,department,RANK() OVER(PARTITION BY department ORDER BY salary)AS dr
FROM(
    SELECT emp_name,salary,department,RANK() OVER(PARTITION BY department ORDER BY salary) dr FROM `Employees`
)AS t 
WHERE dr<=2;

-- Find the second-highest salary in every department.
SELECT emp_name,salary,department,RANK() OVER(PARTITION BY department ORDER BY salary)AS dr
FROM(
    SELECT emp_name,salary,department,RANK() OVER(PARTITION BY department ORDER BY salary) dr FROM `Employees`
)AS t 
WHERE dr=2;

-- For every employee, calculate what percentage of their department's total salary their salary represents.

SELECT *, salary / SUM(salary) OVER(PARTITION BY department) * 100 AS salary_percentage
FROM `Employees`;


-- For every project, calculate its percentage contribution to the total project budget.

SELECT *, budget / SUM(budget) OVER() * 100 AS budget_percentage
FROM `Projects`;

-- For every project, calculate its percentage contribution to the total budget of that project type.
SELECT *,budget/SUM(budget) OVER(PARTITION BY project_name) FROM `Projects`;

-- Rank employees based on their project budget from highest to lowest.
SELECT e.emp_name,p.budget,r