--Dynamic pivoting
----DISTINCT Month removes duplicate month values.
--QUOTENAME(Month) adds square brackets around each month.
--STRING_AGG(..., ',') combines them into a comma-separated string.

select * from SalesData

--DECLARE @Columns NVARCHAR(1000)
--SELECT @Columns = STRING_AGG(QUOTENAME(Month), ',') 
--FROM 
--(
--SELECT  DISTINCT Month,Product, Amount
--FROM SalesData
--) AS Source
--PIVOT
--(
--SUM(Amount)
--FOR Month IN @Columns
--) AS Pivote_Table;

---generating the columns
DECLARE @Columns NVARCHAR(MAX);
DECLARE @sql     NVARCHAR(MAX)
SELECT @Columns =
    STRING_AGG(QUOTENAME(Month), ',')
FROM
(
    SELECT DISTINCT Month
    FROM SalesData
) AS M;

--SELECT @Columns AS GeneratedColumns;

SET @sql = 
'
SELECT Product,' + @Columns + '
FROM 
(
SELECT Product, Month, Amount
FROM SalesData
) AS SourceTable
PIVOT
(
SUM(Amount)
FOR Month IN(' +@Columns +')) AS ptable'

						
SELECT @sql AS script
EXEC sp_sqlexec @sql

 SELECT Product[Feb],[Jan] FROM  ( SELECT Product, Month, Amount FROM SalesData ) AS SourceTable PIVOT ( SUM(Amount) FOR Month IN[Feb],[Jan]) AS ptable
 SELECT Product,[Feb],[Jan] 
 FROM  ( SELECT Product, Month, Amount FROM SalesData ) AS SourceTable 
 PIVOT ( SUM(Amount) FOR Month IN([Feb],[Jan]) AS ptable