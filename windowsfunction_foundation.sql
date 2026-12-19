--Level 1 | Foundations
--Q01  Show each order alongside the total Amount across all orders using OVER().
--SQL / notes: ______________________________________________________________
SELECT OrderID, CustomerID, Amount, SUM(Amount) OVER() AS TotalAmount
FROM PracticeOrders
--__________________________________________________________________________
--Q02  Show each order with its customer total and customer average without collapsing rows.
--SQL / notes: ______________________________________________________________
SELECT OrderID, CustomerID, SUM(Amount) OVER ( PARTITION BY CustomerID) AS TotalAmount,
AVG(Amount) OVER(PARTITION BY CustomerID) AS CustomerAVG 
FROM PracticeOrders
--__________________________________________________________________________
--Q03  Show each order with the number of orders placed in its Region.
--SQL / notes: ______________________________________________________________
SELECT OrderID, Region, COUNT(OrderID) OVER(PARTITION BY Region) AS region_Count
FROM PracticeOrders
--__________________________________________________________________________
--Q04  Calculate a running Amount total per CustomerID ordered by OrderDate then OrderID; use an explicit ROWS frame.
 SELECT OrderID, CustomerID, SUM(Amount) OVER (PARTITION BY CustomerID ORDER BY OrderID, OrderDate)
 FROM PracticeOrders
 SELECT * FROM PracticeOrders
 SELECT * FROM CustomerUpdates