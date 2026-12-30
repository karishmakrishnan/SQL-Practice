--Recursive CTE

WITH CTE_Name AS
(
    -- Anchor Member
    SELECT ...

    UNION ALL

    -- Recursive Member
    SELECT ...
    FROM CTE_Name
    WHERE ...
)
SELECT *
FROM CTE_Name;

SELECT 1 AS num
UNION 
SELECT 1 AS num

WITH Recursive_CTE AS
(
--anchore(starting point of recursion)
SELECT 1 AS NUM

UNION ALL

--recursion with ending condition
SELECT NUM +1 
FROM Recursive_CTE
WHERE NUM <10
)
SELECT * FROM Recursive_CTE;



--Multiple of 2
WITH NumberCTE AS
(
SELECT 2 AS Num

UNION ALL

SELECT Num*2
FROM NumberCTE
WHERE Num < 20

)
SELECT * FROM NumberCTE;

--recursion using 2 coulmns
WITH two_column AS
(
SELECT 1 AS num_1,
	   0 AS num_2

UNION ALL

SELECT num_1+1,
	num_2+2
FROM two_column
WHERE num_1 < 7
)
SELECT * FROM two_column;

WITH EmployeeHierarchy AS
(
    -- Anchor member
    SELECT
        EmployeeID,
        EmployeeName,
        ManagerID,
        0 AS LevelNo
    FROM Employees
    WHERE ManagerID IS NULL

    UNION ALL

    -- Recursive member
    SELECT
        E.EmployeeID,
        E.EmployeeName,
        E.ManagerID,
        H.LevelNo + 1
    FROM Employees E
    INNER JOIN EmployeeHierarchy H
        ON E.ManagerID = H.EmployeeID
)
SELECT *
FROM EmployeeHierarchy;

SELECT * FROM Employees