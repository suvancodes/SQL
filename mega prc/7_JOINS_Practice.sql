SELECT * FROM `Employees`;
SELECT * FROM `projects`;



-- Display employee names with their project names.

SELECT e.emp_name,p.project_name FROM `Employees` e
join `Projects` p
ON e.emp_id = p.emp_id;


-- Display employee name, department and project.

SELECT e.emp_name, e.department,p.project_name
from `Employees` e
join `Projects` p 
ON e.emp_id = p.emp_id;


-- Display all employees, even if they have no project.

SELECT emp_name,project_name FROM `Employees`e
LEFT JOIN `Projects`p 
ON e.emp_id = p.emp_id;


-- Find employees who do not have a project.

SELECT e.emp_name FROM Employees e
LEFT JOIN Projects p
ON e.emp_id = p.emp_id
WHERE p.project_id IS NULL;


-- self-join

-- Find employee and their manager.

SELECT e.emp_name , m.emp_name FROM `Employees` e
JOIN `Employees` m ON e.emp_id = m.manager_id;


-- Find managers and number of employees.

SELECT m.emp_name AS manager ,COUNT(*) AS total_emp
FROM `Employees` e
JOIN `Employees` m ON e.emp_id = m.emp_id
GROUP BY m.emp_name;


-- Total project budget by department.

SELECT e.department, SUM(p.budget) AS total_budget
FROM `Employees` e
JOIN `Projects` p 
ON e.emp_id = p.emp_id
GROUP BY e.department;


-- Employees earning more than ₹60,000 with projects.

SELECT e.emp_name ,e.salary,p.project_name 
FROM `Employees` e 
JOIN `Projects` p 
ON e.emp_id=p.emp_id
WHERE e.salary>60000;