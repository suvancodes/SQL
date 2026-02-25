CREATE TABLE IF NOT EXISTS part3 (
    id INT,
    name VARCHAR(50),
    city VARCHAR(50),
    age INT
);
INSERT INTO part3 (id, name, city, age)
VALUES (1, 'Alice', 'New York', 22),
       (2, 'Subho', 'London', 19),
       (3, 'Akash', 'Tokyo', 12),
       (4, 'Rahul', 'Paris', 15),
       (5, 'Sita', 'Sydney',   25),
         (6, 'Gita', 'Mumbai', 17),
         (7, 'Rohit', 'Delhi', 30),
         (8, 'Anita', 'Bangalore', 16);

SELECT * FROM part3;

UPDATE part3 SET city = 'kolkata' WHERE id < 3;
UPDATE part3 SET city = 'mumbai' WHERE id BETWEEN 3 AND 6;

SELECT AVG(age) FROM part3;

SELECT max(age) FROM part3;
SELECT min(age) FROM part3;
SELECT name FROM part3
WHERE age = (SELECT max(age) FROM part3);


-- GROUP BY

SELECT city, AVG(age) as ave_age
FROM part3
GROUP BY city ORDER BY ave_age DESC;