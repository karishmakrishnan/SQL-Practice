--Q11 | Multiple CTEs
CREATE TABLE dbo.PracticeCustomers (CustomerID int PRIMARY KEY, CustomerName varchar(30), City varchar(30));
CREATE TABLE dbo.PracticeProducts (ProductID int PRIMARY KEY, ProductName varchar(30), Category varchar(30));
CREATE TABLE dbo.PracticeOrders (OrderID int PRIMARY KEY, CustomerID int NULL, ProductID int NULL, Amount decimal(12,2) NULL);
CREATE TABLE dbo.PracticeEmployees (EmployeeID int PRIMARY KEY, EmployeeName varchar(30), ManagerID int NULL, DepartmentID int NULL);
CREATE TABLE dbo.PracticeShifts (ShiftID int PRIMARY KEY, ShiftName varchar(20));
--CTE CustomerSummary calculates order count and total spend per valid customer.
-- CTE QualifiedCustomers filters count >= 2 and total spend > 50000. Select from the second CTE.
WITH CustomerSummary AS
(
SELECT C.CustomerID, C.CustomerName, COUNT(O.OrderID) AS OrderCount, COALESCE(SUM(O.Amount), 0) AS TotalSpend
FROM PracticeCustomers C
INNER JOIN PracticeOrders O
ON C.CustomerID = O.CustomerID
),
QualifiedCustomers AS
(
SELECT * FROM CustomerSummary
WHERE OrderCount >=2 AND TotalSpend > 50000
)
SELECT * FROM QualifiedCustomers;
--SQL / notes: __________________________________________________________________________
--Q12 | Product joins
--Show OrderID, CustomerName, ProductName, Category, Amount for orders having both valid customer and valid product.
WITH ValidCustomer AS
(
SELECT C.CustomerID, C.CustomerName, O.ProductID, O.Amount
FROM PracticeCustomers C
INNER JOIN PracticeOrders O
ON C.CustomerID = O.CustomerID
),
ValidProduct AS
(
SELECT V.CustomerID , V.CustomerName, P.ProductName, P.Category
FROM ValidCustomer V
INNER JOIN PracticeProducts P
ON V.ProductID = P.ProductID
)
SELECT * FROM ValidProduct;
--SQL / notes: __________________________________________________________________________
--Q13 | Category totals
--Use a CTE to calculate total revenue by product category. Ignore NULL Amount and orders referencing unknown products. Return category and revenue.
WITH ProductRevenue AS(
SELECT O.ProductID, P.Category, COALESCE(SUM(O.Amount),0) AS TotalRevenue
FROM PracticeOrders O
INNER JOIN PracticeProducts P
ON P.ProductID = O.ProductID
GROUP BY O.ProductID, P.Category
)
SELECT *
FROM ProductRevenue;

--SQL / notes: __________________________________________________________________________
--Q14 | Unused CTE reasoning
--Define CTE A with all customer totals and CTE B filtering totals > 50000. Select from A. Predict which rows return, then run it.
--SQL / notes: __________________________________________________________________________
--Q15 | FULL OUTER unmatched only
--Using a FULL OUTER JOIN between Customers and Orders, return only unmatched customer rows or unmatched order rows. Include a descriptive IssueType via CASE.
--SQL / notes: __________________________________________________________________________
--Q16 | Products never ordered
--Return ProductID and ProductName for products with no matching Orders row. Choose a LEFT JOIN and test for a missing right-side key.
--SQL / notes: __________________________________________________________________________
--Q17 | Customer totals vs HAVING
--Write the same valid-customer total-spend > 50000 requirement twice: (a) GROUP BY/HAVING; (b) CTE and outer WHERE. Compare results.
--SQL / notes: __________________________________________________________________________
--Q18 | CTE with JOIN
--CTE OrderDetails joins Customers, Orders, and Products for valid relationships. Outer query returns only Electronics purchases with Amount >= 10000.
--SQL / notes: __________________________________________________________________________
--Q19 | Anti-join with NOT EXISTS
--Rewrite Q3 using NOT EXISTS rather than LEFT JOIN/IS NULL. Verify that both approaches return the same customers.
--SQL / notes: __________________________________________________________________________
--Q20 | COUNT vs SUM with NULL
--For each customer, return COUNT(*), COUNT(O.OrderID), COUNT(O.Amount), and SUM(O.Amount) after a LEFT JOIN. Explain the different results for customers without orders and for NULL Amount.
--SQL / notes: __________________________________________________________________________
