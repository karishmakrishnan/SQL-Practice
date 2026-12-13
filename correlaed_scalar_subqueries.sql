--Level 3 | Hard
--Use subqueries and explain what the inner and outer queries return. The first seven are within topics studied; last three are stretch.
--21  Above overall average unit price
--Return orders whose UnitPrice exceeds the average UnitPrice across all orders. Use a scalar subquery.
SELECT OrderID, UnitPrice
FROM CustomerOrders
WHERE UnitPrice >(
SELECT AVG(UnitPrice) FROM CustomerOrders
)

--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--22  Above average quantity
--Return orders with Quantity greater than the overall average Quantity. Preserve decimal precision in the average.
SELECT OrderID, Quantity
FROM CustomerOrders
WHERE Quantity >(
SELECT AVG(Quantity) FROM CustomerOrders)

--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--23  Above average gross amount
--Return orders whose Quantity * UnitPrice exceeds the average gross amount across all orders. Sort descending.
SELECT OrderID, (Quantity*UnitPrice) AS GrossAmount
FROM CustomerOrders
WHERE (Quantity*UnitPrice) > (
SELECT AVG(Quantity*UnitPrice) FROM CustomerOrders)
ORDER BY GrossAmount
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--24  Customers who bought Mobile
--Using IN and a subquery, return all orders from customers who purchased Mobile at least once.
SELECT OrderID, CustomerName
FROM CustomerOrders
WHERE CustomerName IN ( SELECT CustomerName FROM CustomerOrders
WHERE Product = 'Mobile')
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--25  Customers who never bought Mobile
--Using NOT IN, return all orders from customers who never purchased Mobile. State the NULL caveat and assume CustomerName is non-NULL.
SELECT CustomerName, OrderID
FROM CustomerOrders
WHERE CustomerName NOT IN (SELECT CustomerName FROM CustomerOrders
WHERE Product = 'Mobile')
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--26  Customer-specific average
--Use a correlated subquery to return orders whose UnitPrice is greater than that customer’s own average UnitPrice.
SELECT c1.Customername, c1.UnitPrice
FROM CustomerOrders c1
WHERE c1.UnitPrice > ( 
SELECT AVG(c2.UnitPrice) 
FROM CustomerOrders c2
WHERE c2.CustomerName = c1.CustomerName)

--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--27  Customer-specific max
--Use a correlated subquery to return each customer’s order(s) whose UnitPrice equals that customer’s maximum UnitPrice. Keep ties.
SELECT c1.OrderID, c1.CustomerName, c1.UnitPrice
FROM CustomerOrders c1
WHERE c1.UnitPrice = (
SELECT MAX(c2.UnitPrice) FROM CustomerOrders c2
WHERE c2.CustomerName = c1.CustomerName)
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--28  Stretch: NOT EXISTS
--Rewrite Q25 using NOT EXISTS, and explain why it is safer than NOT IN if a subquery can contain NULL.
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--29  Stretch: CTE
--Create a CTE of customer gross totals and filter TotalAmount > 50000 in the outer query.
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
--30  Stretch: window functions
--Use ROW_NUMBER() to rank each customer’s orders by GrossAmount descending, then return the top order per customer. State how you break ties.
--Status: [ ] To do   [ ] Attempted   [ ] Reviewed
