--SubQuery
--The inner query calculates the average unit price.
--The outer query compares each order's unit price against that average.
--Orders with a higher unit price are returned.

--This is called a scalar subquery because the inner query returns a single value.
SELECT * FROM CustomerOrders
--Find orders where the quantity purchased is greater than the average quantity across all orders.

--Expected output columns
--CustomerName
--Product
--Quantity
--UnitPrice
--Your tasks
--Write an inner query to calculate the average quantity.
--Write an outer query to retrieve the required columns.
--Use the scalar subquery inside WHERE.
--Return only orders where Quantity exceeds the average.


SELECT CustomerName, Product, Quantity, UnitPrice
FROM CustomerOrders
WHERE Quantity > (SELECT AVG(Quantity) FROM CustomerOrders)

SELECT AVG(CAST(Quantity AS DECIMAL(10,2)))
FROM CustomerOrders;

--Find orders whose gross purchase amount is greater than the average gross purchase amount across all orders.
--Remember:
--Quantity * UnitPrice
--calculates the gross purchase amount for one order row.
--Required Output
--CustomerName
--Product
--Quantity
--UnitPrice
--GrossAmount
--Your Tasks
--Calculate the average gross purchase amount using an inner query.
--Calculate the gross amount for each order in the outer query.
--Return only orders whose gross amount exceeds the average.
--Sort the results by gross amount in descending order.

SELECT CustomerName, Product, Quantity, UnitPrice, Quantity*UnitPrice AS GrossAmount
FROM CustomerOrders
WHERE Quantity*UnitPrice > (SELECT AVG(CAST(Quantity*UnitPrice AS DECIMAL(10,2))) FROM CustomerOrders)
ORDER BY GrossAmount DESC

--error prediction
SELECT CustomerName, UnitPrice
FROM CustomerOrders
WHERE UnitPrice >
(
    SELECT UnitPrice
    FROM CustomerOrders
);
--Multirow subquery using IN and NOT IN
--Find all orders placed by customers who have purchased a Mobile at least once.
--Use your CustomerOrders table.
--Required columns
--CustomerName
--Product
--Quantity
--UnitPrice
--Requirements
--Write an inner query to identify customers who purchased "Mobile".
--Use IN in the outer query.
--Retrieve all orders placed by those customers, not just their Mobile orders.
SELECT * FROM CustomerOrders

SELECT CustomerName, Product, Quantity, UnitPrice
FROM CustomerOrders
WHERE CustomerName IN(
SELECT CustomerName FROM CustomerOrders WHERE Product = 'Mobile')


--Find all orders placed by customers who have NEVER purchased a Mobile.

--Required columns
--CustomerName
--Product
--Quantity
--UnitPrice
--Your tasks
--Write an inner query identifying customers who purchased Mobile.
--Use NOT IN in the outer query.
--Retrieve all orders belonging to customers who never purchased Mobile.
SELECT CustomerName, Product, Quantity, UnitPrice
FROM CustomerOrders
WHERE CustomerName NOT IN(
SELECT CustomerName 
FROM CustomerOrders
WHERE Product = 'Mobile')