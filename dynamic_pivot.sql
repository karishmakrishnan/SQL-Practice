DECLARE @Columns NVARCHAR(MAX);
DECLARE @SQL NVARCHAR(MAX);

SELECT @Columns =
    STRING_AGG(QUOTENAME(M.Month), ',')
FROM
(
    SELECT DISTINCT Month
    FROM SalesData
) AS M;

SET @SQL = N'
SELECT Region, ' + @Columns + N'
FROM
(
    SELECT Region, Month, Sales
    FROM SalesData
) AS SourceData
PIVOT
(
    SUM(Sales)
    FOR Month IN (' + @Columns + N')
) AS PivotResult;
';

EXEC sp_executesql @SQL;