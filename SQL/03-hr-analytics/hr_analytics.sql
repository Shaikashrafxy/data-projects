CREATE DATABASE HR;
GO
USE HR;

CREATE TABLE Dept(DeptID INT PRIMARY KEY, DeptName VARCHAR(30));
CREATE TABLE Emp(EmpID INT PRIMARY KEY, Name VARCHAR(30), Role VARCHAR(30),
  Salary INT, DeptID INT REFERENCES Dept(DeptID));

INSERT INTO Dept VALUES (1,'IT'),(2,'Sales');
INSERT INTO Emp VALUES (1,'Asha','Developer',60000,1),(2,'Ravi','Tester',45000,1),
(3,'Sana','Executive',35000,2),(4,'John','Manager',70000,2);

-- Employees by department and role
SELECT d.DeptName, e.Role, COUNT(*) AS Employees
FROM Emp e JOIN Dept d ON d.DeptID = e.DeptID
GROUP BY d.DeptName, e.Role;

-- Salary summary
SELECT AVG(Salary) AS AvgSal, MIN(Salary) AS MinSal, MAX(Salary) AS MaxSal FROM Emp;

-- Subquery: who earns above average?
SELECT Name FROM Emp WHERE Salary > (SELECT AVG(Salary) FROM Emp);

-- CTE: compare each person with their department average
WITH A AS (SELECT DeptID, AVG(Salary) AS DeptAvg FROM Emp GROUP BY DeptID)
SELECT e.Name, e.Salary, A.DeptAvg, e.Salary - A.DeptAvg AS Difference
FROM Emp e JOIN A ON A.DeptID = e.DeptID;
