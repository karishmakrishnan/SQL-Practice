--incremental techniques
--1. watermark based loading LastModifiedDate
--2. Change Data Capture
--3. Increamental Load using MERGE

--Query to get latest from source table

DECLARE @LastModifiedDate DATETIME2 = '2026-12-21' --last executed date

SELECT CustmoreID, Name, City, LastModified
FROM SourecCustomer 
WHERE LastModified = @LastModifiedDate

UPDATE ETL_WaterMark
SET LastWatkerMark = '2026-12-21'
WHERE JobName = 'Customer_ETL'



CREATE TABLE TargetCustomer(
CustomerID  INT PRIMARY KEY,
Name VARCHAR(100),
City VARCHAR (100))

INSERT INTO TargetCustomer
VALUES(101,'Rahul','Mumbai'),
(102, 'Priya', 'Bengaluru');

CREATE TABLE SourceCustomers
(
CustomerID INT PRIMARY KEY, 
Name VARCHAR(100),
City VARCHAR(100),
LastModified DATETIME2 
)

INSERT INTO SourceCustomers
VALUES
(101,'Rahul', 'Pune','2026-12-26'),
(102,'Priya', 'Bengaluru','2026-12-20'),
(103,'Sneha', 'Chennai','2026-12-27')

--Considering the watermark is 2026-12-25

SELECT 
CustomerID, Name, City
FROM SourceCustomers
WHERE LastModified > '2026-12-25'


SELECT * FROM SourceCustomers
SELECT * FROM TargetCustomer
UPDATE T
SET T.Name = S.Name,
	T.City = S.City
FROM TargetCustomer T
INNER JOIN SourceCustomers S
ON T.CustomerID = S.CustomerID

SELECT * FROM SourceCustomers
SELECT * FROM TargetCustomer

INSERT INTO TargetCustomer
(
CustomerID,
Name,
City
)
SELECT 
S.CustomerID,
S.Name,
S.City
FROM SourceCustomers S
WHERE LastModified > '2026-12-25'
AND NOT EXISTS
(
SELECT 1
FROM TargetCustomer T
WHERE T.CustomerID = S.CustomerID
)

SELECT * FROM SourceCustomers
SELECT * FROM TargetCustomer