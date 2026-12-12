---GROUP BY

SELECT * FROM CustomerOrders

SELECT CustomerName,
SUM(UnitPrice) AS totalPrice
FROM CustomerOrders
GROUP BY CustomerName

--GROUP BY Conditions
--Throws error city is not included in group by 
SELECT
    CustomerName,
    City,
    SUM(UnitPrice)
FROM CustomerOrders
GROUP BY CustomerName;

--correct query
SELECT CustomerName, City, SUM(UnitPrice) AS TotalPrice
FROM CustomerOrders
GROUP BY CustomerName, City


--Customrs who has price > 3000
SELECT CustomerName, SUM(UnitPrice) AS TotalPrice
FROM CustomerOrders
GROUP BY CustomerName 
HAVING SUM(UnitPrice) > 3000


--FROM: Read CustomerOrders.
--WHERE: Keep only Bengaluru orders.
--GROUP BY: Group orders by customer.
--HAVING: Keep groups whose total exceeds 2000.
--SELECT: Display customer names and totals.

SELECT CustomerName, City, SUM(UnitPrice) AS TotalPrice
FROM CustomerOrders
WHERE City = 'Bangalore'
GROUP BY CustomerName, City
HAVING SUM(UnitPrice) > 3000

--Using our CustomerOrders table, write a query to:

--Find customers who have placed more than one order.

--Your output should contain:

--CustomerName
--TotalOrders
SELECT CustomerName, COUNT(OrderID) AS TotalOrder
FROM CustomerOrders
GROUP BY CustomerName
HAVING COUNT(OrderID) > 1

--Your company wants to identify customers who have generated significant revenue.
--Find customers whose total purchase amount is greater than 5,000.
--Your output should contain:
--CustomerName
--TotalPurchaseAmount
--Requirements
--Group the records by customer.
--Calculate the total purchase amount using SUM().
--Display only customers whose total exceeds 5,000.
--Sort the results by total purchase amount in descending order.


SELECT CustomerName, SUM(UnitPrice) AS TotalAmount
FROM CustomerOrders
GROUP BY CustomerName
HAVING SUM(UnitPrice) > 5000
ORDER BY TotalAmount DESC

SELECT CustomerName, SUM(UnitPrice*Quantity) AS TotalAmount
FROM CustomerOrders
GROUP BY CustomerName
HAVING SUM(UnitPrice*Quantity) > 5000
ORDER BY TotalAmount DESC

SELECT * FROM CustomerOrders
--Find customers from Bengaluru whose total gross purchase amount exceeds ₹10,000.
--Your output should contain:
--CustomerName
--TotalPurchaseAmount
--Requirements
--Filter orders belonging to Bengaluru.
--Group orders by customer.
--Calculate total purchase amount using SUM(Quantity * UnitPrice).
--Display only customers whose total exceeds ₹10,000.
--Sort the results by total purchase amount in descending order.


SELECT CustomerName, SUM(Quantity* UnitPrice) AS TotalAmount
FROM CustomerOrders
WHERE City = 'Bangalore'
GROUP BY CustomerName
HAVING SUM(Quantity*UnitPrice) > 10000
ORDER BY TotalAmount DESC

--Your business team wants to identify customers who have placed multiple orders and generated significant purchase amounts.

--Requirement:

--Find customers who:

--Have placed more than 2 orders.
--Have a total gross purchase amount greater than ₹20,000.
--Output columns
--CustomerName
--TotalOrders
--TotalPurchaseAmount

SELECT CustomerName, COUNT(OrderID) AS TotalOrder, SUM(Quantity*UnitPrice) AS PurchaseAmount
FROM CustomerOrders
GROUP BY CustomerName HAVING COUNT(OrderID) > 2 AND SUM(Quantity*UnitPrice) > 20000
ORDER BY PurchaseAmount DESC