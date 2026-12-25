IF DB_ID('Bank') IS NULL CREATE DATABASE Bank;
GO
USE Bank;
DROP TABLE IF EXISTS Txn;
DROP TABLE IF EXISTS #Summary;

CREATE TABLE Txn(TxnID INT PRIMARY KEY, Customer VARCHAR(30),
  TxnType VARCHAR(10), Amount DECIMAL(12,2), TxnDate DATE);

INSERT INTO Txn VALUES (1,'Asha','Deposit',5000,'2026-01-03'),
(2,'Asha','Withdraw',1000,'2026-02-07'),(3,'Ravi','Deposit',8000,'2026-02-11');

SELECT Customer, TxnType, SUM(Amount) AS Total, AVG(Amount) AS Average
FROM Txn GROUP BY Customer, TxnType;

WITH M AS (SELECT MONTH(TxnDate) AS Mon, TxnType, Amount FROM Txn)
SELECT Mon, TxnType, SUM(Amount) AS Total FROM M GROUP BY Mon, TxnType;

SELECT Customer, SUM(CASE WHEN TxnType='Deposit' THEN Amount ELSE -Amount END) AS Net
INTO #Summary FROM Txn GROUP BY Customer;

SELECT * FROM #Summary ORDER BY Net DESC;
