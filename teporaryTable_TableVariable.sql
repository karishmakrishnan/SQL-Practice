--temporary table
CREATE TABLE #BengaluruCustomers
(
    CustomerID INT,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);
INSERT INTO #BengaluruCustomers
(
    CustomerID,
    CustomerName,
    City
)
SELECT
    CustomerID,
    CustomerName,
    City
FROM StgCustomer
WHERE City = 'Bengaluru';

SELECT * FROM #BengaluruCustomers

--Local temporary table	#TempTable	Current session and applicable nested scopes
--Global temporary table	##TempTable	Other sessions can access it while it exists
CREATE TABLE ##Orders
(
    OrderID INT,
    Amount DECIMAL(10,2)
);

--A table variable is a variable that stores data in a tabular structure.
DECLARE @TableName TABLE
(
ID int
);
--temp table
CREATE TABLE #Customers
(
    CustomerID INT,
    CustomerName VARCHAR(100)
);
--table variable
DECLARE @Customers TABLE
(
    CustomerID INT,
    CustomerName VARCHAR(100)
);
DECLARE @Customers TABLE
(
    CustomerID INT,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);

INSERT INTO @Customers
VALUES
(101, 'Karishma', 'Bengaluru'),
(102, 'Rahul', 'Mumbai'),
(103, 'Priya', 'Chennai');

SELECT *
FROM @Customers;
--SQL Server can maintain statistics on 
--temporary-table columns, helping the optimizer estimate row counts 
--and choose efficient execution plans.

--Table variables don't maintain regular column statistics.
--Modern SQL Server versions can improve 
--table-variable row-count estimates through table 
--variable deferred compilation, available under appropriate
--database compatibility levels, but that doesn't make them 
--universally equivalent to temporary tables.