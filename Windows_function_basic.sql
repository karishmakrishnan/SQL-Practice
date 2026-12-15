SELECT * FROM SalesOrders ORDER BY OrderID;

SELECT * FROM DailySales ORDER BY SaleDate;

SELECT * FROM EmployeeSalaries ORDER BY EmployeeID;

SELECT * FROM PipelineRuns ORDER BY RunID;


--Q01 • Grand total on every order
--Sales reporting: Show OrderID, CustomerName, Amount and the grand total of Amount on every order row. Preserve all 12 rows.
--Concept cue: OVER() without PARTITION BY.
SELECT OrderID, CustomerName, Amount, SUM(AMOUNT) OVER () AS GrantTotal
FROM SalesOrders
--Status:  □ Not started     □ Attempted     □ Corrected
--Q02 • Customer spending total
--Customer analytics: Show every order with CustomerTotal calculated separately for each CustomerID.
SELECT OrderID, CustomerID, CustomerName, SUM(Amount) OVER (PARTITION BY CustomerID) AS CustomerTotal
FROM SalesOrders
--Concept cue: SUM() OVER(PARTITION BY ...).
--Status:  □ Not started     □ Attempted     □ Corrected
--Q03 • Order sequence
--Customer service: Number each customer’s orders from earliest to latest. Return CustomerID, OrderID, OrderDate, OrderSequence.
SELECT CustomerID, OrderID,OrderDate, ROW_NUMBER() OVER(PARTITION BY CustomerID ORDER BY OrderDate) AS OrderSequence
FROM SalesOrders
--Concept cue: ROW_NUMBER(); deterministic ordering.
--Status:  □ Not started     □ Attempted     □ Corrected
--Q04 • Highest amount first
--Retail reporting: Number each customer’s orders from largest to smallest amount. Break ties using higher OrderID first.
SELECT CustomerID, CustomerName,Amount, ROW_NUMBER() OVER(PARTITION BY CustomerID ORDER BY Amount DESC) AS OrderNumber
FROM SalesOrders
--Concept cue: ROW_NUMBER() with two ORDER BY keys.
--Status:  □ Not started     □ Attempted     □ Corrected
--Q05 • Ranking ties
--HR reporting: Display EmployeeID, Department, Salary, and RANK() by Salary descending within department.
SELECT EmployeeID, Department, Salary, RANK() OVER(ORDER BY Salary DESC) AS SlaryRank
FROM EmployeeSalaries
--Concept cue: RANK() with PARTITION BY.
--Status:  □ Not started     □ Attempted     □ Corrected
--Q06 • Dense salary ranks
--HR reporting: Repeat Q05 using DENSE_RANK(). Explain in one sentence why ranks differ for Data department.
--Concept cue: DENSE_RANK() and ties.
--Status:  □ Not started     □ Attempted     □ Corrected
--Q07 • Previous purchase
--Order history: Show each order and the preceding order Amount for the same CustomerID. First order should show NULL.
--Concept cue: LAG() with PARTITION BY.
--Status:  □ Not started     □ Attempted     □ Corrected
--Q08 • Next purchase
--Order history: Show each order and the next order Amount for the same customer. Last order should show NULL.
--Concept cue: LEAD() with PARTITION BY.
--Status:  □ Not started     □ Attempted     □ Corrected
--Q09 • First purchase amount
--Customer onboarding: Show each order alongside the Amount of that customer’s earliest order.
--Concept cue: FIRST_VALUE() ordered by OrderDate, OrderID.
--Status:  □ Not started     □ Attempted     □ Corrected
--Q10 • Running revenue
--Finance: Return SaleDate, Revenue, and cumulative revenue from the earliest date through each row.
--Concept cue: SUM() with ROWS UNBOUNDED PRECEDING to CURRENT ROW.
--Status:  □ Not started     □ Attempted     □ Corrected

 