CREATE TABLE Marks (
    student_id INT,
    student_name VARCHAR(50),
    subject VARCHAR(50),
    marks INT
);

INSERT INTO Marks VALUES (101, 'Rahul', 'Math', 85),
(102, 'Amit', 'Math', 92),
(103, 'Sneha', 'Math', 78),
(101, 'Rahul', 'DSA', 88),
(102, 'Amit', 'DSA', 95),
 (103, 'Sneha', 'DSA', 82);

-- Maximum Marks of Students
SELECT MAX(marks) AS max_marks
FROM Marks;

-- Total Number of Students

SELECT COUNT(DISTINCT student_id) AS total_students
FROM Marks;

-- Subject-wise Maximum Marks (GROUP BY)
SELECT subject, MAX(marks) AS max_marks
FROM Marks
GROUP BY subject;

