--Q2. Customers Without Orders
--Joins | Medium
--Customers(CustomerID, CustomerName) and Orders(OrderID, CustomerID). Return customers who never placed an order.
--Sample input / schema
--Customers: (1,A), (2,B), (3,C)
--Orders: (101,1), (102,1), (103,2)
--Expected result / success criteria
--CustomerID 3

SELECT C.CustomerID AS CustomerID, C.CustomerName AS Name
FROM Customer C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL