

DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS department;

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    d_name VARCHAR(100) NOT NULL
);

CREATE TABLE students (
    r_no INT PRIMARY KEY,
    std_name VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);


INSERT INTO department (dept_id, d_name) VALUES
(101, 'CSE'),
(102, 'ECE'),
(103, 'EEE'),
(104, 'MECH'),
(105, 'CIVIL');


INSERT INTO students (r_no, std_name, dept_id) VALUES
(1,  'Aarav',   101),
(2,  'Diya',    102),
(3,  'Rohan',   103),
(4,  'Isha',    104),
(5,  'Kabir',   105),
(6,  'Meera',   101),
(7,  'Arjun',   102),
(8,  'Nisha',   103),
(9,  'Vikram',  104),
(10, 'Pooja',   105),
(11, 'Sameer',  101),
(12, 'Ananya',  102),
(13, 'Rahul',   103),
(14, 'Sneha',   104),
(15, 'Karan',   105),
(16, 'Neha',    101),
(17, 'Ritika',  102),
(18, 'Manav',   103),
(19, 'Tanya',   104),
(20, 'Yash',    101);

-- a) Student names with their department names
SELECT s.std_name, d.d_name
FROM students s
JOIN department d ON s.dept_id = d.dept_id;

-- b) Details of students who belong to CSE
SELECT s.r_no, s.std_name, s.dept_id
FROM students s
JOIN department d ON s.dept_id = d.dept_id
WHERE d.d_name = 'CSE';