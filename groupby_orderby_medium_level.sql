--Focus on aggregates, grouped results, and logical query processing.
--11  Orders per customer
--Return CustomerName and COUNT(*) as TotalOrders; sort from most orders to fewest.
SELECT * FROM CustomerOrders_Practice
SELECT CustomerName, COUNT(*) AS TotalOrder
FROM CustomerOrders_Practice
GROUP BY CustomerName
ORDER BY TotalOrder DESC
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--12  Gross purchase totals
--Find total gross purchase amount per customer, highest first.
SELECT CustomerName, SUM(Quantity*UnitPrice) AS GrossAmount
FROM CustomerOrders_Practice
GROUP BY CustomerName
ORDER BY GrossAmount DESC
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--13  Multiple grouping keys
--Find gross purchase amount by CustomerName and Product. Explain why one customer may have multiple result rows.
SELECT CustomerNAme, Product, SUM(Quantity* UnitPrice) AS GrossAmount
FROM CustomerOrders_Practice
GROUP BY CustomerName, Product
ORDER BY CustomerName, GrossAmount
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--14  HAVING order count
--Find customers with more than two orders.
SELECT CustomerName, COUNT(OrderID) AS TotalOrder
FROM CustomerOrders_Practice
GROUP BY CustomerName
HAVING COUNT(OrderID) > 2
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--15  HAVING amount
--Find customers with gross purchases exceeding 50000.
SELECT CustomerName, SUM(Quantity*UnitPrice) AS GrossAmount
FROM CustomerOrders_Practice
GROUP BY CustomerName
HAVING SUM(Quantity*UnitPrice) > 50000
ORDER BY GrossAmount
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--16  WHERE then HAVING
--For Bangalore orders only, find customers with gross purchases > 10000.
SELECT CustomerName, SUM(Quantity* UnitPrice) AS GrossAmount, City
FROM CustomerOrders_Practice
WHERE City = 'Bangalore'
GROUP BY CustomerName
HAVING SUM(Quantity* UnitPrice) > 10000
ORDER BY GrossAmount
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--17  Two HAVING conditions
--Find customers with more than two orders AND gross purchases > 20000.
SELECT CustomerName, SUM(Quantity*UnitPrice) AS GrossAmount, COUNT(OrderID) AS TotalOrder
FROM CustomerOrders_Practice
GROUP BY CustomerName
HAVING SUM(Quantity*UnitPrice) > 20000 AND COUNT(OrderID) > 2
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--18  Average order quantity
--Calculate average Quantity per Product, preserving decimals with CAST. Return only products with average > 1.5.
SELECT Product, CAST(AVG(Quantity) AS DECIMAL(10,2)) AS ProductAvg, Quantity
FROM CustomerOrders_Practice
GROUP BY Product, Quantity
HAVING CAST(AVG(Quantity) AS DECIMAL(10,2)) > 1.5 
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--19  Delivered net revenue
--For Delivered orders only, calculate total NetRevenue per customer and sort descending.
SELECT CustomerName, CAST(SUM((Quantity*UnitPrice) - ((UnitPrice*Quantity)*Discount/100)) AS DECIMAL(10,2)) AS NetRevenue, OrderStatus
FROM CustomerOrders_Practice
WHERE OrderStatus = 'Delivered'
GROUP BY CustomerName, OrderStatus
ORDER BY NetRevenue DESC
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--20  Monthly grouping
--Group orders by year and month of OrderDate and return order count and gross total. Do not assume there is more than one month in the sample.
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
SELECT YEAR(OrderDate) AS YearVal, MONTH(OrderDate) AS MonthVal,
CAST(SUM((Quantity*UnitPrice) - ((UnitPrice*Quantity)*Discount/100)) AS DECIMAL(10,2)) AS NetRevenue, COUNT(OrderID) AS TotalCount
FROM CustomerOrders_Practice
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
