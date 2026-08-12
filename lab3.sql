-- find the name of the student cprogramming subject from cse department using join 



CREATE TABLE STUDENT (
    REG_NO INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    DEPT_NAME VARCHAR(50),
    MARKS INT
);

INSERT INTO STUDENT (name, DEPT_NAME, MARKS) VALUES
('Alice', 'CSE', 85),
('Bob', 'CSE', 55),
('Charlie', 'ECE', 70),
('David', 'CSE', 90),
('Eve', 'ECE', 65),
('Frank', 'ME', 72),
('Grace', 'CSE', 88),
('Hannah', 'ECE', 60),
('Ian', 'ME', 75),
('Jack', 'CSE', 92),
('Karen', 'ECE', 68),
('Leo', 'ME', 80),
('Mia', 'CSE', 77),
('Noah', 'ECE', 58),
('Olivia', 'ME', 83),
('Paul', 'CSE', 66),
('Quinn', 'ECE', 74),
('Ryan', 'ME', 69),
('Sophia', 'CSE', 95),
('Tom', 'ECE', 71);

CREATE TABLE DEPARTMENT (
    DEPT_NAME VARCHAR(50),
    SUB_NAME ENUM('C Programming', 'EVS', 'CHEMISTRY')
);

INSERT INTO DEPARTMENT (DEPT_NAME, SUB_NAME) VALUES
('CSE', 'C Programming'),
('ECE', 'EVS'),
('ME', 'CHEMISTRY'),
('CSE', 'EVS'),
('ECE', 'C Programming'),
('ME', 'C Programming'),
('CSE', 'CHEMISTRY'),
('ECE', 'CHEMISTRY'),
('ME', 'EVS'),
('CSE', 'C Programming'),
('ECE', 'EVS'),
('ME', 'CHEMISTRY'),
('CSE', 'EVS'),
('ECE', 'C Programming'),
('ME', 'C Programming'),
('CSE', 'CHEMISTRY'),
('ECE', 'CHEMISTRY'),
('ME', 'EVS'),
('CSE', 'C Programming'),
('ECE', 'EVS');

-- Get the names of students in the CSE department who are taking the C Programming subject.
SELECT DISTINCT s.name
FROM STUDENT s
JOIN DEPARTMENT d ON s.DEPT_NAME = d.DEPT_NAME
WHERE d.SUB_NAME = 'C Programming'
AND s.DEPT_NAME = 'CSE';

