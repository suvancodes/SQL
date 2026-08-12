-- Active: 1771784571765@@127.0.0.1@3306@demo
DROP TABLE IF EXISTS Employees;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    manager_id INT,
    hire_date DATE
);
INSERT INTO Employees VALUES
(1,'Alice','HR',45000,NULL,'2020-01-15'),
(2,'Bob','HR',52000,1,'2021-03-12'),
(3,'Charlie','IT',70000,NULL,'2019-05-10'),
(4,'David','IT',65000,3,'2022-07-21'),
(5,'Eva','IT',72000,3,'2021-11-08'),
(6,'Frank','Sales',50000,NULL,'2018-09-14'),
(7,'Grace','Sales',48000,6,'2023-02-01'),
(8,'Henry','Sales',62000,6,'2022-05-16'),
(9,'Ivy','Finance',80000,NULL,'2017-04-30'),
(10,'Jack','Finance',75000,9,'2020-10-05');

DROP TABLE If EXISTS Projects;

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    emp_id INT,
    project_name VARCHAR(50),
    budget INT
);


INSERT INTO Projects VALUES
(101,2,'HR Portal',100000),
(102,3,'ERP',500000),
(103,4,'ERP',300000),
(104,5,'AI Tool',600000),
(105,7,'CRM',200000),
(106,8,'CRM',250000),
(107,10,'Finance App',400000);