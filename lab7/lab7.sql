DROP Table IF EXISTS `Department`;
DROP Table IF EXISTS `Employee`;


CREATE TABLE DEPARTMENT (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

CREATE TABLE EMPLOYEE (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Dept_ID INT,
    Manager_ID INT,
    Marital_Status VARCHAR(20),
    FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);

INSERT INTO DEPARTMENT VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');

INSERT INTO EMPLOYEE VALUES
(101, 'Rahul', 1, NULL, 'Married'),
(102, 'Amit', 2, 101, 'Single'),
(103, 'Priya', 2, 101, 'Married'),
(104, 'Sneha', NULL, 102, 'Single'),
(105, 'Rohit', 3, 101, 'Married');


SELECT D.Dept_ID, D.Dept_Name, E.Emp_Name
FROM DEPARTMENT D
LEFT JOIN EMPLOYEE E
ON D.Dept_ID = E.Dept_ID;

SELECT E.Emp_ID, E.Emp_Name, D.Dept_Name
FROM EMPLOYEE E
LEFT JOIN DEPARTMENT D
ON E.Dept_ID = D.Dept_ID;

SELECT E.Emp_ID,
       E.Emp_Name,
       D.Dept_ID,
       D.Dept_Name
FROM EMPLOYEE E
LEFT JOIN DEPARTMENT D
ON E.Dept_ID = D.Dept_ID

UNION ALL

SELECT E.Emp_ID,
       E.Emp_Name,
       D.Dept_ID,
       D.Dept_Name
FROM EMPLOYEE E
RIGHT JOIN DEPARTMENT D
ON E.Dept_ID = D.Dept_ID
WHERE E.Emp_ID IS NULL;

SELECT E.Emp_ID, E.Emp_Name, D.Dept_ID, D.Dept_Name
FROM EMPLOYEE E
LEFT JOIN DEPARTMENT D
ON E.Dept_ID = D.Dept_ID

UNION

SELECT E.Emp_ID, E.Emp_Name, D.Dept_ID, D.Dept_Name
FROM EMPLOYEE E
RIGHT JOIN DEPARTMENT D
ON E.Dept_ID = D.Dept_ID;

SELECT E.Emp_Name AS Employee,
       M.Emp_Name AS Manager
FROM EMPLOYEE E
LEFT JOIN EMPLOYEE M
ON E.Manager_ID = M.Emp_ID;

SELECT Emp_Name
FROM EMPLOYEE
WHERE Emp_ID NOT IN (
    SELECT DISTINCT Manager_ID
    FROM EMPLOYEE
    WHERE Manager_ID IS NOT NULL
);
SELECT Emp_Name
FROM EMPLOYEE
WHERE Marital_Status = 'Married';