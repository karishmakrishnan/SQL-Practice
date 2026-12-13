--Write queries using basic SQL and transformations.
--01  Explore orders
--Return all rows, then return only OrderID, CustomerName, Product, and UnitPrice.
SELECT * FROM CustomerOrders_Practice
SELECT OrderId, CustomerName, Product, UnitPrice
FROM CustomerOrders_Practice
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--02  Filter cities
--Find orders from Bangalore or Mumbai, sorted by OrderDate ascending.
SELECT OrderID, CustomerName, City, OrderDate
FROM CustomerOrders_Practice
WHERE City = 'Bangalore' OR City = 'Mumbai'
ORDER BY OrderDate
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--03  Distinct customers
--List unique customers and unique cities; explain why DISTINCT is not the same as GROUP BY aggregation.
SELECT DISTINCT CustomerName
FROM CustomerOrders_Practice
SELECT DISTINCT City
FROM CustomerOrders_Practice
-- distict return the unique values from the column we are describing group by group the matching row together as per the goup by column specify
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--04  Price threshold
--Find orders where UnitPrice >= 20000 and Quantity >= 2.
SELECT OrderID, CustomerName, UnitPrice, Quantity
FROM CustomerOrders_Practice
WHERE UnitPrice >= 20000 AND Quantity >= 2
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--05  Status classification
--Use CASE to label Delivered as Complete, Cancelled as Excluded, and all other statuses as Open.
SELECT OrderID, CustomerName,
CASE
	WHEN OrderStatus = 'Delivered' THEN 'Completed'
	WHEN OrderStatus = 'Cancelled' THEN 'Excluded'
	ELSE 'Open'
END AS Labels
FROM CustomerOrders_Practice
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--06  Gross amount
--Calculate GrossAmount for each order and sort by highest GrossAmount.
SELECT OrderID, CustomerName, Quantity*UnitPrice AS GrossAmount
FROM CustomerOrders_Practice
ORDER BY GrossAmount DESC
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--07  Discount and net
--Calculate GrossAmount, DiscountAmount, and NetRevenue for each order; show two decimal places.
SELECT CAST(SUM(Quantity*UnitPrice) AS DECIMAL(10,2)) AS GrossAmount,
CAST(SUM((UnitPrice*Quantity)*Discount/100) AS DECIMAL(10,2)) AS DiscountAmount, 
CAST(SUM((Quantity*UnitPrice) - ((UnitPrice*Quantity)*Discount/100)) AS DECIMAL(10,2)) AS NetRevenue
FROM CustomerOrders_Practice
--corrected
SELECT
    OrderID,
    CustomerName,

    CAST(Quantity * UnitPrice AS DECIMAL(18,2))
        AS GrossAmount,

    CAST(
        (Quantity * UnitPrice) * Discount / 100.0
        AS DECIMAL(18,2)
    ) AS DiscountAmount,

    CAST(
        (Quantity * UnitPrice)
        - ((Quantity * UnitPrice) * Discount / 100.0)
        AS DECIMAL(18,2)
    ) AS NetRevenue

FROM CustomerOrders_Practice;
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--08  NULL handling
--Show how COALESCE would replace a NULL City with Unknown; do not modify stored data.
SELECT CustomerName, COALESCE(City, 'Unknown')
FROM CustomerOrders_Practice
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--09  String cleaning
--Display CustomerName in uppercase and a trimmed Product column; explain why TRIM can help imported CSV data.
SELECT UPPER(TRIM(CustomerName))
FROM CustomerOrders_Practice
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--10  Safe conversion
--Using literal strings "2500", "45.5", and "bad", demonstrate TRY_CAST to INT/DECIMAL and identify which yields NULL.
SELECT TRY_CAST('2500' AS INT) AS Amount, TRY_CAST('45.5' AS DECIMAL(10,2)) AS TimeVal, 
TRY_CAST('bad' AS INT) AS Invalidval
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
