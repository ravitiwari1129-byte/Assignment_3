CREATE DATABASE Assignment3
USE Assignment3

CREATE TABLE Customer (
	CustomerId INT PRIMARY KEY,
	Name VARCHAR(50) NOT NULL,
	Email VARCHAR(50),
	CreatedAt DATE
)


CREATE TABLE Product (
	ProductId INT PRIMARY KEY,
	ProductName VARCHAR(50) NOT NULL,
	Price DECIMAL(10,2) CHECK (Price>0),
	Stock INT 
)


CREATE TABLE [Order] (
	OrderId INT PRIMARY KEY,
	CustomerId INT,
	ProductId INT,
	Quantity INT CHECK (Quantity>0),
	OrderDate DATE,
	CONSTRAINT fk_CustomerId FOREIGN KEY(CustomerId) REFERENCES Customer(CustomerId),
	CONSTRAINT fk_ProductId FOREIGN KEY(ProductId) REFERENCES Product(ProductId)
)

SELECT * FROM Customer
SELECT * FROM Product
SELECT * FROM [Order]

INSERT INTO Customer 
(CustomerId,Name,Email,CreatedAt)
VALUES 
(1001,'Amit','amit@gmail.com','2026-01-01'),
(1002,'Bablu','bablu@gmail.com','2024-02-10'),
(1003,'Chirag','chirag@gmail.com','1990-01-23'),
(1004,'Dhairya','dhairya@gmail.com','2024-05-19'),
(1005,'Ekta','ekta@gmail.com','2026-10-17'),
(1006,'Fardeen','fardeen@gmail.com','2022-08-11'),
(1007,'Gaurav','gaurav@gmail.com','2020-07-05'),
(1008,'Himanshu','himanshu@gmail.com','2023-12-22'),
(1009,'Ikra','ikra@gmail.com','2021-01-01'),
(1010,'John','john@gmail.com','2002-09-09')

INSERT INTO Product 
(ProductId,ProductName,Price,Stock)
VALUES 
(1,'Laptop',65000.00,10),
(2,'Smartphone',25000.00,25),
(3,'Headphones',1500.50,50),
(4,'Keyboard',800.00,40),
(5,'Mouse',500.00,60),
(6,'Monitor',12000.00,15),
(7,'Printer',9000.00,8),
(8,'Webcam',2200.75,20),
(9,'Speaker',3000.00,30),
(10,'External Hard Drive', 5500.00,12)

INSERT INTO [Order]
(OrderId,CustomerId,ProductId,Quantity,OrderDate)
VALUES
(1,1001,1,2,'2026-04-01'),
(2,1001,2,1,'2026-04-01'),  
(3,1002,1,2,'2026-04-02'),  
(4,1002,3,1,'2026-04-02'),
(5,1003,2,5,'2026-04-03'),
(6,1003,2,5,'2026-04-03'),
(7,1004,4,1,'2026-04-04'),
(8,1005,5,3,'2026-04-05'),
(9,1005,5,3,'2026-04-05'),  
(10,1001,1,2,'2026-04-01')


INSERT INTO [Order]
(OrderId,CustomerId,ProductId,Quantity,OrderDate)
VALUES
(11,1001, 1, 4, '2026-05-04'),
(12, 1001, 2, 7, '2026-05-10'),  
(13, 1002, 1, 9, '2026-05-02'),  
(14, 1002, 3, 2, '2026-05-19'),
(15, 1003, 2, 6, '2026-05-12'),
(16, 1003, 2, 5, '2026-05-11')

SELECT COUNT(OrderId) AS TotalOrders,CustomerId
FROM [Order]
GROUP BY CustomerId

SELECT SUM(p.Price*o.Quantity) As TotalRevenue
FROM [Order] AS o
JOIN Product AS p
ON o.ProductId = p.ProductId

SELECT AVG(Quantity) AS AverageQuantity
FROM [Order]

SELECT ProductName
FROM Product
WHERE Stock < 10

SELECT *
FROM [Order]
WHERE OrderDate <= '2026-04-03' AND OrderDate >= '2026-03-19'

SELECT CustomerId,COUNT(*) AS TotalOrders
FROM [Order]
GROUP BY CustomerId
HAVING COUNT(*) > 3

SELECT TOP 3 ProductName,Price
FROM Product
ORDER BY Price DESC

SELECT Customer.Name,[Order].*
FROM Customer
INNER JOIN [Order]
ON Customer.CustomerId = [Order].CustomerId

INSERT INTO Product 
(ProductId,ProductName,Price,Stock)
VALUES 
(11,'Pen Drive',1200.00,8)

UPDATE Product
SET Stock = Stock - 2
WHERE Stock > 50

DELETE FROM Product
WHERE Stock = 0

ALTER TABLE Product
ADD Discount DECIMAL(10,2)

SELECT * INTO #Temp FROM Product
SELECT * FROM #Temp
DROP TABLE #Temp
