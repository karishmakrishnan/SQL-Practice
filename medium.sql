--My SQL / notes: __________________________________________________________
--Q2. Specific Columns
--My SQL / notes: __________________________________________________________
--Q3. DISTINCT
--My SQL / notes: __________________________________________________________
--Q4. WHERE
--My SQL / notes: __________________________________________________________
--Q5. AND / OR
--My SQL / notes: __________________________________________________________
--Q6. ORDER BY
--Sort all orders by UnitPrice descending, then OrderDate ascending when prices are equal.

--Retrieve all records from CustomerOrders.
SELECT *
FROM CustomerOrders

--Display CustomerName, City, Product and UnitPrice.
SELECT CustomerName, City, Product, UnitPrice
FROM CustomerOrders

--Find all unique cities from which customers placed orders.
SELECT DISTINCT City
FROM CustomerOrders

--Retrieve orders where UnitPrice is greater than 20,000.
SELECT OrderID, Quantity, UnitPrice
FROM CustomerOrders
WHERE UnitPrice > 20000

--Retrieve orders where (City = Bangalore AND Category = Electronics) OR (City = Mumbai AND OrderStatus = Pending).
SELECT OrderID, City, Category, OrderStatus
FROM CustomerOrders
WHERE (City = 'Bangalore' AND Category = 'Electronics') OR (City = 'Mumbai' OR OrderStatus = 'Pending')

--Sort all orders by UnitPrice descending, then OrderDate ascending when prices are equal.
SELECT *
FROM CustomerOrders
ORDER BY UnitPrice DESC

SELECT * 
FROM CustomerOrders
ORDER BY OrderDate ASC