SELECT * FROM Employees;
WITH emp_hierarchy AS
(

--Anchor table
SELECT 
E.EmployeeID, E.EmployeeName, E.ManagerID, 0 AS LevelNo
FROM Employees E 
WHERE E.EmployeeID = 2

UNION ALL
--COndition
SELECT E.EmployeeID, E.EmployeeName, E.ManagerID, H.LevelNo+1
FROM Employees E
INNER JOIN emp_hierarchy H
ON H.EmployeeID = E.ManagerID
)
SELECT * FROM emp_hierarchy;

WITH Emp_Mngr_Hierachy AS
(

SELECT E.EmployeeID, E.EmployeeName, E.ManagerID, 0 AS LevelNo
FROM Employees E
WHERE E.EmployeeID = 9

UNION ALL

SELECT E.EmployeeID, E.EMployeeName, E.ManagerID, H.LevelNo+1
FROM Employees E
INNER JOIN Emp_Mngr_Hierachy H
ON E.EmployeeID = H.ManagerID
)
SELECT * FROM Emp_Mngr_Hierachy;


WITH Date_Add AS
(
SELECT CAST('2026-01-01' AS DATE) AS CurrentDate

UNION ALL

SELECT DATEADD(DAY, 1, CurrentDate)
FROM Date_Add
WHERE CurrentDate < CAST('2026-01-07' AS DATE)
)
SELECT * FROM Date_Add

CREATE TABLE Transactions1
(
    TransactionID INT PRIMARY KEY,
    TransactionDate DATE,
    Amount DECIMAL(10,2)
);

INSERT INTO Transactions1
(TransactionID, TransactionDate, Amount)
VALUES
(101, '2026-01-01', 500.00),
(102, '2026-01-03', 700.00),
(103, '2026-01-06', 300.00);

SELECT * FROM Transactions1;

WITH Missing_date AS
(
SELECT T.TransactionDate
FROM Transactions1 T

UNION ALL

SELECT DATEADD(DAY, 1,TransactionDate)
FROM Missing_date
WHERE TransactionDate < CAST('2026-01-06' AS DATE)
)
SELECT M.TransactionDate 
FROM Missing_date M
LEFT JOIN Transactions1 T
ON M.TransactionDate = T.TransactionDate
WHERE M.TransactionDate IS NOT NULL


-----------------------------------
WITH DateRange AS
(
    SELECT
        MIN(TransactionDate) AS StartDate,
        MAX(TransactionDate) AS EndDate
    FROM Transactions1
),
DateSeries AS
(
    -- Anchor member

SELECT StartDate AS DateRange1
	FROM DateRange

UNION ALL

    -- Recursive member
SELECT DATEADD(DAY, 1, D.DateRange1) AS DateRange1
FROM DateSeries D
WHERE D.DateRange1 < (SELECT EndDate FROM DateRange)
)
SELECT DateRange1
FROM DateSeries
LEFT JOIN Transactions1
ON DateSeries.DateRange1 = Transactions1.TransactionDate
WHERE Transactions1.TransactionDate IS NULL
