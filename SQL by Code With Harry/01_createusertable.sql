-- Active: 1771784571765@@127.0.0.1@3306@sqlbycodewithharry
CREATE DATABASE IF NOT EXISTS sqlbycodewithharry;
USE sqlbycodewithharry;

CREATE TABLE if NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    salary DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


SELECT COUNT(*) FROM users;


CREATE VIEW high_salary_users AS
SELECT id, name, salary
FROM users
WHERE salary > 70000;
SELECT * FROM high_salary_users;


SHOW INDEXES FROM users;

SELECT * FROM users


DROP TABLE users;