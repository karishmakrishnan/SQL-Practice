--Level 3 | Frames and analytics
--Q12  Calculate a three-row moving average per customer (current plus two previous rows). Explain what happens for the first two rows.
SELECT OrderID, CustomerID, Amount,AVG(Amount) OVER(PARTITION BY CustomerID
ORDER BY OrderID 
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS MovingAvg
FROM PracticeOrders
--SQL / notes: ______________________________________________________________
--__________________________________________________________________________
--Q13  Calculate a cumulative average per Region ordered by OrderDate, OrderID.
--SQL / notes: ______________________________________________________________
SELECT OrderID,OrderDate, CustomerID, Amount,Region, AVG(Amount) OVER(PARTITION BY Region
ORDER BY OrderDate, OrderID
ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS Cumulative_avg
FROM PracticeOrders
--__________________________________________________________________________
--Q14  Compare ROWS vs RANGE cumulative SUM ordered only by Amount. Explain what happens for the two Amount=200 rows.
--SQL / notes: ______________________________________________________________
SELECT OrderID, CustomerID, Amount,SUM(Amount) OVER(PARTITION BY CustomerID
ORDER BY OrderID 
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Movingsum_rows, 
SUM(Amount) OVER(PARTITION BY CustomerID
ORDER BY OrderID 
RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Movingsum_range
FROM PracticeOrders
--__________________________________________________________________________
--Q15  Calculate a centered three-row SUM across all orders ordered by OrderID (one preceding, current, one following).
--SQL / notes: ______________________________________________________________
SELECT OrderID,OrderDate, CustomerID, Amount,Region, SUM(Amount) OVER(
ORDER BY  OrderID
ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS sum_3
FROM PracticeOrders
--__________________________________________________________________________
--Q16  For each customer, show Amount as a percentage of that customer's total, rounded to two decimals. Avoid integer division.
SELECT
    OrderID,
    CustomerID,
    Amount,
    ROUND(
        Amount * 100.0 /
        NULLIF(SUM(Amount) OVER (PARTITION BY CustomerID), 0),
        2
    ) AS AmountPercentage
FROM PracticeOrders;