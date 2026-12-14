CREATE TABLE dbo.PracticeCustomers (CustomerID int PRIMARY KEY, CustomerName varchar(30), City varchar(30));
CREATE TABLE dbo.PracticeProducts (ProductID int PRIMARY KEY, ProductName varchar(30), Category varchar(30));
CREATE TABLE dbo.PracticeOrders (OrderID int PRIMARY KEY, CustomerID int NULL, ProductID int NULL, Amount decimal(12,2) NULL);
CREATE TABLE dbo.PracticeEmployees (EmployeeID int PRIMARY KEY, EmployeeName varchar(30), ManagerID int NULL, DepartmentID int NULL);
CREATE TABLE dbo.PracticeShifts (ShiftID int PRIMARY KEY, ShiftName varchar(20));

--Q1 | INNER JOIN
--Return OrderID, CustomerName, and Amount for orders with a valid CustomerID. Sort by OrderID.
SELECT O.OrderID, C.CustomerName, O.Amount
FROM PracticeOrders O
INNER JOIN PracticeCustomers C
ON O.CustomerID = C.CustomerID
ORDER BY O.OrderID 
--SQL / notes: __________________________________________________________________________
--Q2 | LEFT JOIN
--Return every customer with their OrderID, including customers with no orders. Show CustomerID, CustomerName, OrderID.
SELECT C.CustomerID, C.CustomerName, O.OrderID
FROM PracticeCustomers C
LEFT JOIN PracticeOrders O
ON C.CustomerID = O.CustomerID
--SQL / notes: __________________________________________________________________________
--Q3 | Missing orders
--Find customers who have never placed an order. Return CustomerID and CustomerName only.
WITH CustomerSummary AS
(
SELECT C.CustomerID, C.CustomerName, O.OrderID
FROM PracticeCustomers C
LEFT JOIN PracticeOrders O
ON C.CustomerID = O.CustomerID
)
SELECT CustomerID, CustomerName
FROM CustomerSummary
WHERE OrderID IS NULL

--SQL / notes: __________________________________________________________________________
--Q4 | Orphan orders
--Find orders with no matching customer. Return OrderID and the CustomerID stored in Orders.
SELECT O.OrderID, O.CustomerID
FROM PracticeOrders O
LEFT JOIN PracticeCustomers C
ON O.CustomerID = C.CustomerID
WHERE C.CustomerID IS NULL
--SQL / notes: __________________________________________________________________________
--Q5 | RIGHT JOIN equivalence
--Write two queries that return all orders with matching customer names: one RIGHT JOIN and one LEFT JOIN with tables reversed. 
--Explicitly select the same columns in the same order.
SELECT O.OrderID, C.CustomerName
FROM PracticeOrders O
LEFT JOIN PracticeCustomers C
ON O.CustomerID = C.CustomerID

SELECT O.OrderID, C.CustomerName
FROM PracticeCustomers C
RIGHT JOIN PracticeOrders O
ON O.CustomerID = C.CustomerID
--SQL / notes: __________________________________________________________________________
--Q6 | FULL OUTER JOIN
--Return CustomerID from both tables and OrderID for all matched and unmatched customer/order rows. Explain why one customer can appear multiple times.
SELECT C.CustomerID, O.OrderID
FROM PracticeCustomers C
FULL OUTER JOIN PracticeOrders O
ON C.CustomerID = O.CustomerID
--SQL / notes: __________________________________________________________________________
--Q7 | CROSS JOIN
--Generate every employee–shift pairing. Return EmployeeName and ShiftName; predict the row count before running.
SELECT E.EmployeeID, E.EmployeeName, S.ShiftName
FROM PracticeEmployees E
CROSS JOIN PracticeShifts S
--SQL / notes: __________________________________________________________________________
--Q8 | LEFT JOIN + COUNT
--Return every customer and their number of orders, including zero. Group by CustomerID and CustomerName; use COUNT(OrderID).
SELECT C.CustomerID, C.CustomerName, COUNT(O.OrderID) AS totalOrders
FROM PracticeCustomers C
LEFT JOIN PracticeOrders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName

--SQL / notes: __________________________________________________________________________
--Q9 | LEFT JOIN + SUM
--Return every customer and total spend; replace NULL totals with 0. Group by customer key and name.
SELECT C.CustomerID, C.CustomerName, COALESCE(SUM(O.Amount), 0) AS TotalSpend
FROM PracticeCustomers C
LEFT JOIN PracticeOrders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName;

--SQL / notes: __________________________________________________________________________
--Q10 | Basic CTE
--Use a CTE named CustomerTotals to calculate each customer’s total amount from valid customer/order matches. Return totals strictly above 50000.

WITH CustomerTotals AS
(
SELECT C.CustomerID, C.CustomerName, COALESCE(SUM(O.Amount), 0) AS TotalAmount
FROM PracticeCustomers C
LEFT JOIN PracticeOrders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
)
SELECT * FROM CustomerTotals
WHERE TotalAmount > 50000
