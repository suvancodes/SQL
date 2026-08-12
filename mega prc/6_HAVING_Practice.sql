-- Display departments having more than 2 employees.
SELECT department, COUNT(*) AS employee_count
FROM Employees GROUP BY department
HAVING employee_count > 2;

-- Display departments whose total salary exceeds ₹1,50,000.
SELECT department, SUM(salary) AS total_salary
FROM Employees GROUP BY department
HAVING total_salary > 150000;
