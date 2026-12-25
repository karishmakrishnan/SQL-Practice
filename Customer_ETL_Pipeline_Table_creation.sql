--to store incoming customer records

CREATE TABLE StgCustomer_ETL
(
    CustomerID INT,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);

--target table
CREATE TABLE DimCustomer_ETL
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);
--ETL table to record the transaction details
CREATE TABLE ETL_AuditLog_Practice
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    BatchID INT,
    ProcedureName VARCHAR(100),
    StartTime DATETIME2,
    EndTime DATETIME2,
    RecordsInserted INT,
    ExecutionStatus VARCHAR(20),
    ErrorMessage VARCHAR(4000)
);
INSERT INTO StgCustomer_ETL
(
    CustomerID,
    CustomerName,
    City
)
VALUES
(101, 'Karishma', 'Bengaluru'),
(102, 'Rahul', 'Mumbai'),
(103, 'Priya', 'Chennai');

SELECt * FROM StgCustomer_ETL