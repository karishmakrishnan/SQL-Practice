CREATE TABLE SalesData (
    Product VARCHAR(50),
    Month VARCHAR(20),
    Amount INT
);

INSERT INTO SalesData VALUES
('Laptop', 'Jan', 1000),
('Laptop', 'Feb', 1500),
('Mobile', 'Jan', 800),
('Mobile', 'Feb', 1200);

SELECT * FROM SalesData;

SELECT Product, [Jan], [Feb]
FROM
(
    SELECT Product, Month, Amount
    FROM SalesData
) AS SourceTable
PIVOT
(
    SUM(Amount)
    FOR Month IN ([Jan], [Feb])
) AS PivotTable;

INSERT INTO SalesData
VALUES ('Laptop', 'Jan', 2000);

--EmployeeID	Department	Gender
--1	IT	Male
--2	IT	Female
--3	HR	Female
--4	HR	Female
--5	Finance	Male
--6	IT	Male

--We want this output:

--Department	Male	Female
--IT	2	1
--HR	0	2
--Finance	1	0

SELECT Department, ISNULL([Male], 0) AS Male, ISNULL([Female], 0 ) AS Female
FROM 
(
SELECT Department, Gender, EmployeeID
FROM Employee_Table
)AS SourceTAble
PIVOT(
COUNT(EmployeeID)
FOR Gender IN([Male], [Female]
)AS Employee_Pivote


--EmployeeID	Department	Year	Salary
--1	IT	2024	60000
--2	IT	2024	80000
--3	IT	2025	90000
--4	HR	2024	50000
--5	HR	2025	70000
--6	HR	2025	90000

--Department	2024	2025
--IT	70000	90000
--HR	50000	80000

SELECT Department, [2024], [2025], [2026]
FROM 
(
SELECT Department, Year, Salary
FROM Employee_Table
) AS SourceTable
PIVOT
(
 AVG(Salary)
 FOR Year IN ([2024], [2025])
 ) AS Pivoyr_table