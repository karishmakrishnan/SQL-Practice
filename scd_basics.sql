--CREATE DATABASE SCD


--SCD Type 0 where valus once inserted will not change
CREATE TABLE DimCustomer
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    DateOfBirth DATE
);

INSERT INTO DimCustomer
VALUES (101, 'Karishma', '2000-05-10');

CREATE TABLE DimCustomer1
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);
INSERT INTO DimCustomer1
VALUES
(101, 'Karishma', 'Bengaluru'),
(102, 'Rahul', 'Mumbai'),
(103, 'Priya', 'Chennai');
CREATE TABLE StgCustomer
(
    CustomerID INT,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);
INSERT INTO StgCustomer
VALUES
(101, 'Karishma', 'Hyderabad');

UPDATE DimCustomer1
SET
DimCustomer1.City = StgCustomer.City
FROM DimCustomer1
INNER JOIN StgCustomer
ON DimCustomer1.CustomerID = StgCustomer.CustomerID
WHERE DimCustomer1.City <> StgCustomer.City

SELECT * FROM DimCustomer1
SELECT * FROM StgCustomer
---SCD type 1 using merge
INSERT INTO StgCustomer
VALUES(102,'Rahul', 'Pune'),
(104, 'Sneha', 'Delhi')


MERGE INTO DimCustomer1 AS DC
USING StgCustomer AS SC
ON DC.CustomerID = SC.CustomerID

WHEN MATCHED AND
(
DC.CustomerName <> SC.CustomerName 
OR
DC.City <> SC.City
)
THEN UPDATE
SET 
DC.CustomerName = SC.CustomerName,
DC.City = SC.City

WHEN NOT MATCHED BY TARGET
THEN
INSERT(CustomerID, CustomerName, City)
VALUES(SC.CustomerID, SC.CustomerName, SC.City);

CREATE TABLE DimCustomer2
(
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    CustomerName VARCHAR(100),
    City VARCHAR(100),
    StartDate DATE NOT NULL,
    EndDate DATE,
    IsCurrent BIT NOT NULL
);
INSERT INTO DimCustomer2
(
    CustomerID,
    CustomerName,
    City,
    StartDate,
    EndDate,
    IsCurrent
)
VALUES
(101, 'Karishma', 'Bengaluru', '2025-01-01', NULL, 1),
(102, 'Rahul', 'Mumbai', '2025-01-01', NULL, 1);

CREATE TABLE StgCust
(
CustomerID INT, CustomerName VARCHAR(30), City VARCHAR(30)
)

INSERT INTO StgCust
VALUES(101, 'Karishma', 'Hydrabad')

--expire the old record

UPDATE DimCustomer2
SET
DimCustomer2.EndDate = '2026-12-25',
DimCustomer2.IsCurrent = 0
FROM DimCustomer2
INNER JOIN StgCust
ON DimCustomer2.CustomerID = StgCust.CustomerID
WHERE DimCustomer2.IsCurrent = 1 AND
DimCustomer2.City <> StgCust.City

SELECT * FROM DimCustomer2
SELECT * FROM StgCust

--inser new record dimension
INSERT INTO DimCustomer2
(
    CustomerID,
    CustomerName,
    City,
    StartDate,
    EndDate,
    IsCurrent
)
SELECT
    S.CustomerID,
    S.CustomerName,
    S.City,
    '2025-08-01',
    NULL,
    1
FROM StgCustomer S
WHERE NOT EXISTS
(
    SELECT 1
    FROM DimCustomer2 T
    WHERE T.CustomerID = S.CustomerID
    AND T.IsCurrent = 1
);

ALTER TABLE StgCust
ADD IsCurrent INT 
SELECT 1 FROM StgCust
WHERE CustomerID = 102