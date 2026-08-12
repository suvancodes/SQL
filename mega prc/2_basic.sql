

-- display all employees

SELECT * FROM `Employees`;

-- display all emp_name and salary

SELECT emp_name,salary FROM `Employees`;

-- Display employees earning more than 60,000.

SELECT emp_name FROM `Employees` WHERE salary>60000;

-- Display all employees from the IT department.

SELECT emp_name FROM `Employees` WHERE department = 'IT';

-- Display employees hired after 1 January 2021.


SELECT emp_name FROM `Employees` WHERE hire_date>'2021-01-01';
