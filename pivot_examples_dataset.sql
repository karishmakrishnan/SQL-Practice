CREATE TABLE SalesData
(
    Region VARCHAR(20),
    Month VARCHAR(10),
    Sales INT
);

INSERT INTO SalesData
VALUES
('East', 'Jan', 1000),
('East', 'Feb', 1500),
('West', 'Jan', 2000),
('West', 'Feb', 2500),
('East', 'Mar', 1800),
('West', 'Mar', 3000);

SELECT * FROM SalesData

SELECT DISTINCT Month FROM SalesData

SELECT QUOTENAME(Month) AS ColumnName
FROM (
SELECT DISTINCT Month FROM SalesData) AS M;

SELECT
    Region,
    Jan,
    Feb
FROM
(
    SELECT Region, Month, Sales
    FROM SalesData
) AS SourceData
PIVOT
(
    SUM(Sales)
    FOR Month IN ([Jan], [Feb])
) AS PivotResult;

SELECT STRING_AGG(QUOTENAME(Month),',') AS ColumnName
FROM ( SELECT DISTINCT Month FROM SalesData) AS M

DECLARE @ColumnName1 NVARCHAR(MAX)

SELECT @ColumnName1  = (SELECT STRING_AGG(QUOTENAME(Month), ',') AS Columnname
FROM( SELECT DISTINCT Month FROM SalesData) AS M)

SELECT @ColumnName1 AS DynamicColumn

DECLARE @SQL NVARCHAR(MAX)
DECLARE @ColumnName NVARCHAR(MAX)
SELECT @ColumnName  = (SELECT STRING_AGG(QUOTENAME(Month), ',') AS Columnname
FROM( SELECT DISTINCT Month FROM SalesData) AS M)
SET @SQL = N'
SELECT Region,'+ @ColumnName+N'
FROM (
SELECT Region, Month, Sales
FROM SalesData
) AS M
PIVOT
(
SUM (Sales) 
FOR Month IN'+ @ColumnName+N'
)AS PivoteResult';

SELECT @SQL AS DynamivQuery

EXEC sp_executesql @SQL;

INSERT INTO SalesData (Region, Month, Sales)
VALUES
('East', 'Apr', 2200),
('West', 'Apr', 3500);



