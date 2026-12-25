IF DB_ID('Hospital') IS NULL CREATE DATABASE Hospital;
GO
USE Hospital;
DROP TABLE IF EXISTS Bill, Visit, Patient, Dept;

CREATE TABLE Dept(DeptID INT PRIMARY KEY, DeptName VARCHAR(30));
CREATE TABLE Patient(PatientID INT PRIMARY KEY, Name VARCHAR(30));
CREATE TABLE Visit(VisitID INT PRIMARY KEY, PatientID INT REFERENCES Patient,
  DeptID INT REFERENCES Dept, VisitDate DATE, Admitted BIT);
CREATE TABLE Bill(BillID INT PRIMARY KEY, VisitID INT REFERENCES Visit, Amount INT);

INSERT INTO Dept VALUES (1,'Cardiology'),(2,'Ortho');
INSERT INTO Patient VALUES (1,'Asha'),(2,'Ravi');
INSERT INTO Visit VALUES (1,1,1,'2026-01-10',1),(2,2,2,'2026-02-12',0);
INSERT INTO Bill VALUES (1,1,12000),(2,2,1500);

UPDATE Bill SET Amount = 1800 WHERE BillID = 2;
INSERT INTO Patient VALUES (3,'Test');
DELETE FROM Patient WHERE PatientID = 3;

WITH S AS (SELECT v.DeptID, v.PatientID, b.Amount
  FROM Visit v JOIN Bill b ON b.VisitID = v.VisitID)
SELECT d.DeptName, COUNT(DISTINCT S.PatientID) AS Patients, SUM(S.Amount) AS Billing
FROM S JOIN Dept d ON d.DeptID = S.DeptID GROUP BY d.DeptName;

SELECT YEAR(VisitDate) AS Y, MONTH(VisitDate) AS M, DAY(VisitDate) AS D, COUNT(*) AS Visits
FROM Visit GROUP BY YEAR(VisitDate), MONTH(VisitDate), DAY(VisitDate);
