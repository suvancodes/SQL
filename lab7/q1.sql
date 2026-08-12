DROP TABLE `Employee`;
CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(101,'Rahul','HR',35000),
(102,'Priya','IT',60000),
(103,'Amit','Finance',55000),
(104,'Sneha','IT',65000),
(105,'Rohan','HR',40000),
(106,'Karan','Marketing',45000),
(107,'Neha','IT',70000),
(108,'Vikas','Finance',50000),
(109,'Anjali','Marketing',48000),
(110,'Sourav','HR',42000),
(111,'Ritika','IT',75000),
(112,'Arjun','Finance',58000),
(113,'Pooja','IT',62000),
(114,'Manish','Marketing',46000),
(115,'Simran','HR',39000),
(116,'Deepak','IT',68000),
(117,'Nisha','Finance',54000),
(118,'Akash','IT',71000),
(119,'Kavita','Marketing',47000),
(120,'Raj','IT',66000);

-- Find Maximum Salary
SELECT MAX(Salary) AS Maximum_Salary
FROM Employee;

-- Find Minimum Salary
SELECT MIN(Salary) AS Minimum_Salary
FROM Employee;

-- Find Average Salary
SELECT AVG(Salary) AS Average_Salary
FROM Employee;

-- Find Total Salary Paid by Each Department
SELECT Department, SUM(Salary) AS Total_Salary
FROM Employee
GROUP BY Department;

-- Count Employees in Each Department and Display Only Departments Having More Than 5 Employees
SELECT Department, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Department
HAVING COUNT(*) > 5;

-- Find Employees Whose Salary is Greater Than the Average Salary of All Employees
SELECT EmpID, Name, Department, Salary
FROM Employee
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employee
);