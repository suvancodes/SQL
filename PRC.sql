-- Active: 1771784571765@@127.0.0.1@3306@sqlbycodewithharry
SELECT * FROM users;

UPDATE users SET salary = 70000 WHERE id = 5;

UPDATE users SET name = 'aisha ki chut' WHERE email = 'aisha@example.com';


UPDATE users SET salary = salary+10000 WHERE salary<60000;

SELECT NOW();

 SELECT name, gender,
       IF(gender = 'Female', 'Yes', 'No') AS is_female
FROM users;


