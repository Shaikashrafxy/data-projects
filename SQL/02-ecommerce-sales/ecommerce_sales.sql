CREATE DATABASE Ecommerce;
GO
USE Ecommerce;

CREATE TABLE Sales(OrderID INT, OrderDate DATE, Customer VARCHAR(30),
  Product VARCHAR(30), Category VARCHAR(30), Qty INT, Price DECIMAL(10,2));

INSERT INTO Sales VALUES
(1,'2026-01-05','Asha','Phone','Electronics',1,15000),
(2,'2026-01-09','Ravi','Shirt','Fashion',3,700),
(3,'2026-02-02','Asha','Headset','Electronics',2,1200);

-- Overall figures
SELECT SUM(Qty*Price) AS Revenue, COUNT(DISTINCT OrderID) AS Orders,
  SUM(Qty) AS Units, AVG(Qty*Price) AS AvgLine,
  MIN(Price) AS MinPrice, MAX(Price) AS MaxPrice
FROM Sales;

-- Top categories
SELECT Category, SUM(Qty*Price) AS Revenue FROM Sales
GROUP BY Category HAVING SUM(Qty*Price) > 5000;

-- By product
SELECT Product, SUM(Qty*Price) AS Revenue FROM Sales GROUP BY Product;

-- By customer
SELECT Customer, SUM(Qty*Price) AS Revenue FROM Sales GROUP BY Customer;

-- By month
SELECT YEAR(OrderDate) AS Y, MONTH(OrderDate) AS M, SUM(Qty*Price) AS Revenue
FROM Sales GROUP BY YEAR(OrderDate), MONTH(OrderDate) ORDER BY Y, M;
