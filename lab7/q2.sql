DROP Table if EXISTS `Customer`;
DROP Table if EXISTS `Order`;


CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

INSERT INTO Customer VALUES
(101,'Rahul'),(102,'Priya'),(103,'Amit'),(104,'Sneha'),
(105,'Rohan'),(106,'Neha'),(107,'Vikas'),(108,'Pooja'),
(109,'Arjun'),(110,'Anjali'),(111,'Karan'),(112,'Simran'),
(113,'Deepak'),(114,'Nisha'),(115,'Akash'),(116,'Ritika'),
(117,'Raj'),(118,'Kavita'),(119,'Manish'),(120,'Sourav');

INSERT INTO Orders VALUES
(1001,101,2500),(1002,102,4000),(1003,103,1500),
(1004,104,3200),(1005,105,2700),(1006,106,4500),
(1007,107,5000),(1008,108,3500),(1009,109,2000),
(1010,110,3800),(1011,111,2900),(1012,112,4100),
(1013,113,2300),(1014,114,3400),(1015,115,2700),
(1016,116,4900),(1017,117,5100),(1018,101,3000),
(1019,102,2800),(1020,103,3600);

-- a. Inner Join
SELECT Customer.CustomerID, Name, OrderID, Amount
FROM Customer
INNER JOIN Orders
ON Customer.CustomerID = Orders.CustomerID;

-- b. Left Join
SELECT Customer.CustomerID, Name, OrderID, Amount
FROM Customer
LEFT JOIN Orders
ON Customer.CustomerID = Orders.CustomerID;

-- c. Right Join
SELECT Customer.CustomerID, Name, OrderID, Amount
FROM Customer
RIGHT JOIN Orders
ON Customer.CustomerID = Orders.CustomerID;

-- d. Full Outer Join
SELECT Customer.CustomerID, Name, OrderID, Amount
FROM Customer
LEFT JOIN Orders
ON Customer.CustomerID = Orders.CustomerID

UNION

SELECT Customer.CustomerID, Name, OrderID, Amount
FROM Customer
RIGHT JOIN Orders
ON Customer.CustomerID = Orders.CustomerID;

-- e. Customers who never placed an order
SELECT Name
FROM Customer
LEFT JOIN Orders
ON Customer.CustomerID = Orders.CustomerID
WHERE OrderID IS NULL;