CREATE DATABASE IF NOT EXISTS demo;
USE demo;


-- cteate a table  

CREATE TABLE IF NOT EXISTS me (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  age INT
);

-- insert data  


INSERT INTO me (name, age)
VALUES ('Subho', 19),
       ('Subh', 16),
       ('Subhajit', 20);

-- read data from the table
SELECT * FROM me;

-- change the column name 

ALTER TABLE me
RENAME COLUMN name TO full_name;

SELECT * FROM me;
INSERT INTO me (full_name, age)
VALUES ('SUBHAM', 21);

-- normaly ORDER BY order the data in asscending order but if we want to order the data in descending order then we can use DESC keyword
SELECT * FROM me
ORDER BY age DESC
;



-- UPDATE NAME 

UPDATE me
SET full_name = 'SUBHOMOY'
WHERE age = 21;


-- DELETE DATA

DELETE FROM me WHERE age=21;


