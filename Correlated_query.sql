--A correlated subquery is not necessarily used to compare columns.
--Its defining feature is that the inner query references a value from the outer query.

--Find orders whose unit price is greater than the average unit price of orders placed by the same customer.

--Use your existing CustomerOrders table.

--Required output
--CustomerName
--Product
--UnitPrice
--Your tasks
--Give the outer table an alias, C1.
--Give the inner table an alias, C2.
--Calculate the average UnitPrice for the matching customer.
--Compare the outer row's UnitPrice against that average.
--Return only orders exceeding their customer's average.


SELECT c1.CustomerName, c1.Product, c1.UnitPrice
FROM CustomerOrders c1
WHERE c1.UnitPrice >(
SELECT AVG(UnitPrice)
FROM CustomerOrders c2
WHERE c1.CustomerName = c2.CustomerName)