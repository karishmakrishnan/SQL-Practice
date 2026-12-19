--Level 2 | Ranking and navigation
--Q05  Assign ROW_NUMBER() to orders within each Region from highest Amount to lowest, using OrderID to break ties.
--SQL / notes: ______________________________________________________________

SELECT OrderID, CustomerID, Region, Amount, ROW_NUMBER() OVER (PARTITION BY Region ORDER BY Amount DESC) RowNumber
FROM PracticeOrders
--__________________________________________________________________________
--Q06  Show RANK() and DENSE_RANK() for all orders ordered by Amount DESC. Explain in one sentence why ties differ.

SELECT OrderID, CustomerID, Amount, RANK() OVER(ORDER BY Amount DESC) AS Rank,
DENSE_RANK()OVER (ORDER BY Amount DESC) AS DenseRank
FROM PracticeOrders;
--SQL / notes: ______________________________________________________________
--__________________________________________________________________________
--Q07  Return the top two DISTINCT Amount levels per Region, including every tied order. Use a CTE.
--SQL / notes: ______________________________________________________________
WITH CustomerSummary AS(
SELECT OrderID, CustomerID, Region, Amount, DENSE_RANK()OVER(PARTITION BY Region ORDER BY Amount DESC) AS RankNumber
FROM PracticeOrders
)
SELECT * FROM CustomerSummary
WHERE RankNumber <=2;
--__________________________________________________________________________
--Q08  Divide all orders into three NTILE buckets by Amount DESC, OrderID ASC. Report the bucket for each order.
--SQL / notes: ______________________________________________________________
--__________________________________________________________________________
SELECT *, NTILE(3) OVER( ORDER BY Amount DESC, OrderID ASC) AS Bucket
FROM PracticeOrders
--Q09  Show the previous and next Amount per customer in OrderDate/OrderID order. Use -1 as the missing-row default.
SELECT OrderID, CustomerID, Amount, LAG(Amount,1,-1) OVER (ORDER BY OrderDate) AS PreviousAmount
FROM PracticeOrders
--SQL / notes: ______________________________________________________________
--__________________________________________________________________________
--Q10  Calculate the difference between each order and its previous order for the same customer. Keep the first order for each customer.
SELECT OrderID,CustomerID, Amount, Amount - LAG(Amount) OVER(PARTITION BY CustomerID ORDER BY OrderID) AS Differences
FROM PracticeOrders
--SQL / notes: ______________________________________________________________
--__________________________________________________________________________
--Q11  Show FIRST_VALUE(Amount) and LAST_VALUE(Amount) for each customer by OrderDate, OrderID. Make LAST_VALUE cover the whole partition.
--SQL / notes: ______________________________________________________________
SELECT CustomerID, OrderDate, FIRST_VALUE(Amount) OVER (PARTITION BY CustomerID ORDER BY OrderDate,OrderID)AS firstOrder, LAST_VALUE (Amount) OVER(PARTITION BY CustomerID ORDER BY OrderDate, OrderID
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)AS lastOrder
FROM PracticeOrders
--__________________________________________________________________________
 SELECT * FROM PracticeOrders
 SELECT * FROM CustomerUpdates