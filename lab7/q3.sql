DROP TABLE IF EXISTS Student;

CREATE TABLE Student(
    StdID INT PRIMARY KEY,
    StdName VARCHAR(50),
    Department VARCHAR(30),
    TotalMarks INT
);

INSERT INTO Student VALUES
(101,'Rahul','CSE',450),
(102,'Priya','ECE',470),
(103,'Amit','ME',420),
(104,'Sneha','CSE',480),
(105,'Rohan','EE',410),
(106,'Neha','CSE',460),
(107,'Vikas','ECE',440),
(108,'Pooja','ME',430),
(109,'Arjun','EE',400),
(110,'Anjali','CSE',490),
(111,'Karan','ECE',450),
(112,'Simran','ME',440),
(113,'Deepak','EE',420),
(114,'Nisha','CSE',470),
(115,'Akash','ECE',460),
(116,'Ritika','ME',450),
(117,'Raj','EE',430),
(118,'Kavita','CSE',500),
(119,'Manish','ECE',480),
(120,'Sourav','ME',460);

-- (a)
SELECT Department, COUNT(*) AS Number_of_Students
FROM Student
GROUP BY Department
ORDER BY Number_of_Students DESC;

-- (b)
SELECT StdID, StdName, Department, TotalMarks
FROM Student S1
WHERE TotalMarks =
(
    SELECT MAX(TotalMarks)
    FROM Student S2
    WHERE S1.Department = S2.Department
);