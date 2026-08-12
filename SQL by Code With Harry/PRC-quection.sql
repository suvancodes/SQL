-- Active: 1771784571765@@127.0.0.1@3306@sqlbycodewithharry

-- Get users whose name starts with ‘A’.
SELECT name FROM users WHERE name LIKE "A%"


-- Get users whose salary is between 50,000 and 70,000.
SELECT * FROM users WHERE salary BETWEEN 50000 AND 70000;

-- Show top 5 highest paid users.

SELECT name FROM users ORDER BY salary DESC LIMIT 5;


-- Get all users ordered by salary descending.
SELECT name,salary FROM users ORDER BY salary DESC;


-- Get 5 users starting from the 6th row (pagination).


SELECT name
FROM users
ORDER BY id
LIMIT 5 OFFSET 5;

-- Show distinct genders from users.
SELECT DISTINCT gender as type_of_gender from users

-- Get the 3 youngest users.
SELECT name,date_of_birth FROM users ORDER BY date_of_birth DESC LIMIT 3;

-- Increase salary by 5,000 for users earning less than 60,000.

UPDATE users SET salary = salary + 5000 WHERE salary<60000;

-- Change gender of user “Ishaan” to ‘Other’.
ALTER TABLE users MODIFY COLUMN gender ENUM('male','female','hizra');
UPDATE users SET gender = 'hizra' WHERE name = 'Ishaan';


-- Count total users.
SELECT COUNT(DISTINCT name) FROM users;

-- Get average salary.
SELECT AVG(salary) FROM users;

-- Get highest and lowest salary.
SELECT MAX(salary),min(salary) FROM users;
-- Get total salary paid to all users.
SELECT SUM(salary) FROM users;
-- Count users by gender (use GROUP BY).
SELECT gender , COUNT(*) FROM users GROUP BY gender;


-- Get average salary by gender.
SELECT gender , AVG(salary) FROM users GROUP BY gender;

-- Show genders where average salary > 65,000.
SELECT gender ,AVG(salary) FROM users GROUP BY gender HAVING AVG(salary)>60000;

-- Count users per city (use JOIN).
SELECT a.city,COUNT(u.name) FROM users u 
INNER JOIN addresses a 
ON u.id =a.user_id GROUP BY a.city;


-- Get user name with their city (INNER JOIN).
SELECT u.name , a.city
     FROM users u
     INNER JOIN addresses a
     ON u.id = a.user_id;
-- Get all users with their address (LEFT JOIN).

SELECT u.name , a.*
    FROM users u 
    LEFT JOIN addresses a
    ON u.id = a.user_id;

-- Get users living in ‘Mumbai’.
SELECT u.name 
    FROM users u 
    INNER JOIN addresses a 
    ON u.id = a.user_id 
    WHERE a.city = 'Mumbai';
-- Get users from ‘Delhi’ earning more than 60,000.
SELECT u.name ,u.salary
    FROM users u 
    INNER JOIN addresses a ON u.id = a.user_id WHERE a.city = 'Delhi' AND u.salary >60000;



SELECT * FROM users;
SELECT * FROM addresses;