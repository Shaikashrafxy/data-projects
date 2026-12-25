--CREATE DATABASE RetailStore;
USE RetailStore;
CREATE TABLE Customers(CustomerID INT PRIMARY KEY, Name VARCHAR(50), City VARCHAR(30));
CREATE TABLE Products(ProductID INT PRIMARY KEY, Name VARCHAR(50), Price DECIMAL(10,2), Stock INT);
CREATE TABLE Orders(OrderID INT PRIMARY KEY, OrderDate DATE,
  CustomerID INT REFERENCES Customers(CustomerID),
  ProductID INT REFERENCES Products(ProductID), Qty INT);

  USE RetailStore;
INSERT INTO Customers VALUES
(1,'Asha','Pune'),(2,'Ravi','Delhi'),(3,'Sana','Hyderabad'),(4,'John','Mumbai');
INSERT INTO Products VALUES
(1,'Rice',60,100),(2,'Oil',150,8),(3,'Sugar',45,50),(4,'Tea',220,5);
INSERT INTO Orders VALUES
(1,'2026-01-05',1,1,5),(2,'2026-02-10',2,2,2),
(3,'2026-03-12',3,4,1),(4,'2026-03-20',4,3,4);

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;




USE RetailStore;

-- Update: one unit of oil was sold
UPDATE Products SET Stock = 7 WHERE ProductID = 2;

-- Add a test customer, then delete it
INSERT INTO Customers VALUES (5,'Test','Goa');
DELETE FROM Customers WHERE CustomerID = 5;

-- Which products are running low?
SELECT * FROM Products WHERE Stock < 10 ORDER BY Stock;

-- What are the total sales?
SELECT SUM(o.Qty * p.Price) AS TotalSales
FROM Orders o
JOIN Products p ON p.ProductID = o.ProductID;
