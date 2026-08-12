-- Create Department Table
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

-- Create Employee Table
CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Salary INT,
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

-- Create Works Table
CREATE TABLE Works (
    Work_ID INT PRIMARY KEY,
    Emp_ID INT,
    Project_Name VARCHAR(50),
    Hours_Worked INT,
    FOREIGN KEY (Emp_ID) REFERENCES Employees(Emp_ID)
);

-- Insert Records into Departments
INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');

-- Insert Records into Employees
INSERT INTO Employees VALUES
(101, 'Rahul', 50000, 2),
(102, 'Anita', 45000, 1),
(103, 'Sourav', 60000, 2),
(104, 'Priya', 55000, NULL);

-- Insert Records into Works
INSERT INTO Works VALUES
(201, 101, 'Website Development', 40),
(202, 102, 'Recruitment System', 25),
(203, 103, 'AI Project', 50);

SELECT Employees.Emp_ID,
       Employees.Emp_Name,
       Departments.Dept_Name
FROM Employees
LEFT OUTER JOIN Departments
ON Employees.Dept_ID = Departments.Dept_ID;

SELECT Employees.Emp_ID,
       Employees.Emp_Name,
       Departments.Dept_Name
FROM Employees
RIGHT OUTER JOIN Departments
ON Employees.Dept_ID = Departments.Dept_ID;