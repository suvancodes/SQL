SELECT emp_name,salary FROM `Employees` ORDER BY salary;

-- Display all employees sorted by salary in descending order.
SELECT emp_name,salary FROM `Employees` ORDER BY salary DESC;


-- Display employees sorted by department (A–Z).
SELECT emp_name,department FROM `Employees` ORDER BY department;


-- Q5. Sort employees first by department (A–Z) and then by salary (highest first).

SELECT emp_name,department,salary FROM `Employees` ORDER BY department ASC,salary DESC;


-- Display the top 3 highest-paid employees.
SELECT emp_name,salary FROM `Employees` ORDER BY salary DESC LIMIT 3;

-- Display the 5 lowest-paid employees.

SELECT emp_name,salary FROM `Employees` ORDER BY salary ASC LIMIT 5;

-- Q8. Display all unique departments.
SELECT DISTINCT department FROM `Employees`;


-- Q11. Display the newest employee.

SELECT emp_name,hire_date FROM `Employees` ORDER BY hire_date DESC;

-- Display employees sorted by the length of their name.

SELECT emp_name FROM `Employees` ORDER BY LENGTH(emp_name) DESC;

-- Q14. Display the second highest salary (simple approach).

SELECT emp_name FROM `Employees` ORDER BY salary DESC LIMIT 1 OFFSET 1;


-- Display the top 3 highest-paid employees in alphabetical order.

SELECT * FROM (
    SELECT * FROM
    `Employees` 
    ORDER BY salary
    LIMIT 3
) AS temp
ORDER BY emp_name;