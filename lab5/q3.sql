CREATE TABLE Employee (
    emp_id INT,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT
);

INSERT INTO Employee VALUES (1, 'Rahul', 101, 50000),
(2, 'Amit', 101, 60000),
(3, 'Sneha', 102, 55000),
(4, 'Priya', 102, 65000),
(5, 'Karan', 103, 70000);

SELECT dept_id, AVG(salary) AS avg_salary
FROM Employee
GROUP BY dept_id;