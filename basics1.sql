--Q7. NULL Handling
--Find orders with NULL DeliveryDate. Show OrderID, CustomerName, OrderStatus and DeliveryDate.
--My SQL / notes: __________________________________________________________
--Q8. NOT
--Retrieve orders that are not Electronics and not Cancelled.
--My SQL / notes: __________________________________________________________
--Q9. TOP
--Find the top 5 orders by total order value (Quantity * UnitPrice). Show OrderID, CustomerName, Product and TotalOrderValue.
--My SQL / notes: __________________________________________________________
--Q10. COUNT
--Find total order count and separate counts for Delivered, Pending and Cancelled.
--My SQL / notes: __________________________________________________________
--Q11. MIN / MAX
--Find minimum and maximum UnitPrice, earliest OrderDate and latest OrderDate.
--My SQL / notes: __________________________________________________________
--Q12. SUM
--Calculate total sales (Quantity * UnitPrice) for Delivered orders, ignoring discounts.
--My SQL / notes: __________________________________________________________
--Q13. AVG
--Calculate average UnitPrice for Electronics orders.
--My SQL / notes: __________________________________________________________
--Q14. Multiple Filters
--Retrieve Delivered orders dated Jan 1 to Feb 28, 2025, with UnitPrice > 10,000 and Discount >= 5. Sort newest first.
--My SQL / notes: __________________________________________________________

SELECT * FROM CustomerOrders
--Find orders with NULL DeliveryDate. Show OrderID, CustomerName, OrderStatus and DeliveryDate.
SELECT OrderID, CustomerName, OrderStatus, DeliveryDate
FROM CustomerOrders
WHERE DeliveryDate IS NULL

--Retrieve orders that are not Electronics and not Cancelled.
SELECT OrderID, CustomerName, Category, OrderStatus
FROM CustomerOrders
WHERE (Category != 'Electronics') AND (OrderStatus != 'Cancelled')

--Find the top 5 orders by total order value (Quantity * UnitPrice). Show OrderID, CustomerName, Product and TotalOrderValue.
SELECT TOP (5)
OrderID, CustomerName, Product,
(Quantity*UnitPrice) AS TotalOrderValue
FROM CustomerOrders

--Find total order count and separate counts for Delivered, Pending and Cancelled.
SELECT COUNT(OrderID) AS TotalOrder, OrderStatus
FROM CustomerOrders
GROUP BY (OrderStatus) 

--Find minimum and maximum UnitPrice, earliest OrderDate and latest OrderDate.
SELECT MIN(UnitPrice) AS MinimumUnitPrice,
MAX(UnitPrice) AS MaxUnitPrice,
MIN(OrderDate) AS OlderOrderDate,
MAX(OrderDate) AS LatestOrderDate
FROM CustomerOrders

--Calculate total sales (Quantity * UnitPrice) for Delivered orders, ignoring discounts.
SELECT SUM((Quantity * UnitPrice)) AS TotalSale
FROM CustomerOrders
WHERE OrderStatus = 'Delivered'

--Calculate average UnitPrice for Electronics orders.
SELECT AVG(UnitPrice)
FROM CustomerOrders
WHERE Category = 'Electronics'

--Retrieve Delivered orders dated Jan 1 to Feb 28, 2025, with UnitPrice > 10,000 and Discount >= 5. Sort newest first.
SELECT * 
FROM CustomerOrders
WHERE (OrderDate BETWEEN '2025-01-01' AND '2025-02-28') AND (UnitPrice>10000 AND Discount>=5)
ORDER BY OrderDate DESC