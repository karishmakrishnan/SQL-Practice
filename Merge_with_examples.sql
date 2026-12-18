CREATE TABLE TargetCustomers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO TargetCustomers
VALUES
(101, 'Rahul', 'Mumbai'),
(102, 'Priya', 'Delhi'),
(103, 'Amit', 'Pune');


CREATE TABLE SourceCustomers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO SourceCustomers
VALUES
(101, 'Rahul', 'Bengaluru'),
(102, 'Priya', 'Delhi'),
(104, 'Neha', 'Hyderabad');


--General syntax for merging 2 tables
--MERGE TargetTable AS T
--USING SourceTable AS S
--ON T.CustomerID = S.CustomerID

--WHEN MATCHED THEN
--    UPDATE SET ...

--WHEN NOT MATCHED BY TARGET THEN
--    INSERT (...);

SELECT * FROM SourceCustomers
SELECT * FROM TargetCustomers

MERGE TargetCustomers AS T
USING SourceCustomers AS S
ON T.CustomerID  = S.CustomerID
WHEN MATCHED 
AND (
S.CustomerName <> T.CustomerName OR S.City <> T.City
)
THEN 
UPDATE SET 
	T.CustomerName = S.CustomerName,
	T.City = S.City
	
WHEN NOT MATCHED BY TARGET THEN
INSERT (CustomerID, CustomerName, City)
VALUES(S.CustomerID,S.CustomerName,S.City);

ALTER TABLE TargetCustomers
ADD IsActive BIT NOT NULL DEFAULT 1;



MERGE TargetCustomers AS T
USING SourceCustomers AS S
ON T.CustomerID = S.CustomerID

WHEN MATCHED
    AND (
        T.CustomerName <> S.CustomerName
        OR T.City <> S.City
    )
THEN
    UPDATE SET
        T.CustomerName = S.CustomerName,
        T.City = S.City

WHEN NOT MATCHED BY TARGET
THEN
    INSERT (CustomerID, CustomerName, City)
    VALUES (S.CustomerID, S.CustomerName, S.City);

MERGE TargetCustomers AS T
USING SourceCustomers AS S
ON T.CustomerID = S.CustomerID
WHEN NOT MATCHED BY SOURCE
    AND T.IsActive = 1
THEN
    UPDATE SET
        T.IsActive = 0;