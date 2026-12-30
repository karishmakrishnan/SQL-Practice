--Q04. Running total with stable order
--Difficulty: Medium  |  SQL Server T-SQL
--Sales(SaleID,SaleDate,Amount). Return each row and cumulative Amount ordered by SaleDate,SaleID. 
--Sample (1,Jan1,100),(2,Jan1,50),(3,Jan2,25) -> totals 100,150,175.
SELECT SaleID, SaleDate, Amount, SUM(Amount)OVER(PARTITION BY SaleID ORDER BY SaleDate, SaleID) AS Cumulative_Amount
FROM Sales
--Approach / edge cases: __________________________________________________
--Q05. All missing invoice IDs
--Difficulty: Hard  |  SQL Server T-SQL
--Invoices(InvoiceID) has 1001,1002,1005,1006,1010. Return every missing integer strictly between MIN and MAX: 
--1003,1004,1007,1008,1009. Use T-SQL; avoid assumptions about a permanent numbers table.
--Approach / edge cases: __________________________________________________
--Q06. Latest customer row
--Difficulty: Medium  |  SQL Server T-SQL
--CustomerHistory(CustomerID,UpdatedAt,LoadID,City). 
--Return latest row per customer using UpdatedAt descending, then LoadID descending to break ties. Include all columns.
--Approach / edge cases: __________________________________________________
WITH Cust_sum AS
(
SELECT CustomerID, UpdatedAt, LoadID, City, ROW_NUMBER() OVER(PARTITION BY CustomerID ORDER BY UpdatedAt DESC, LoadID ASC) AS row_num
FROM CustomerHistory
)
SELECT * FROM Cust_sum
WHERE ro_num = 1

--Q07. Orders with no payments
--Difficulty: Medium  |  SQL Server T-SQL
--Orders(OrderID,CustomerID) and Payments(PaymentID,OrderID). Return orders without a matching payment. 
--Include orders with NULL customer IDs; avoid duplicates.

SELECT DISTINCT O.OrderID, C.CustomerID,
FROM Orders O
LEFT JOIN Payments P
ON O.OrderID = P.OrderID
WHERE P.OrderID IS NULL OR O.CustomerID iS NULL

--Approach / edge cases: __________________________________________________
--Q08. Monthly revenue and growth
--Difficulty: Hard  |  SQL Server T-SQL
--Sales(SaleID,SaleDate,Amount). Return month (YYYY-MM), monthly revenue, previous month revenue, and percentage change. 
--Include missing months between first and last sale with zero revenue; percentage is NULL when previous revenue is zero.
--Approach / edge cases: __________________________________________________
--Q09. Overlapping effective-date records
--Difficulty: Hard  |  SQL Server T-SQL
--PriceHistory(ProductID,ValidFrom,ValidTo,Price). ValidTo is exclusive and NULL means open-ended. 
--Return pairs of overlapping records for same ProductID, each pair once; touching boundaries are not overlaps.
