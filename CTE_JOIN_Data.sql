DROP TABLE IF EXISTS dbo.PracticeOrders;
DROP TABLE IF EXISTS dbo.PracticeProducts;
DROP TABLE IF EXISTS dbo.PracticeCustomers;
DROP TABLE IF EXISTS dbo.PracticeEmployees;
DROP TABLE IF EXISTS dbo.PracticeShifts;
CREATE TABLE dbo.PracticeCustomers (CustomerID int PRIMARY KEY, CustomerName varchar(30), City varchar(30));
CREATE TABLE dbo.PracticeProducts (ProductID int PRIMARY KEY, ProductName varchar(30), Category varchar(30));
CREATE TABLE dbo.PracticeOrders (OrderID int PRIMARY KEY, CustomerID int NULL, ProductID int NULL, Amount decimal(12,2) NULL);
CREATE TABLE dbo.PracticeEmployees (EmployeeID int PRIMARY KEY, EmployeeName varchar(30), ManagerID int NULL, DepartmentID int NULL);
CREATE TABLE dbo.PracticeShifts (ShiftID int PRIMARY KEY, ShiftName varchar(20));
INSERT dbo.PracticeCustomers VALUES
(1,'Rahul','Bengaluru'),(2,'Priya','Mumbai'),(3,'Amit','Delhi'),(4,'Sneha','Pune'),(5,'Kiran','Bengaluru');
INSERT dbo.PracticeProducts VALUES
(10,'Laptop','Electronics'),(20,'Mouse','Accessories'),(30,'Monitor','Electronics'),(40,'Keyboard','Accessories');
INSERT dbo.PracticeOrders VALUES
(101,1,10,50000),(102,1,20,5000),(103,2,10,60000),
(104,2,30,10000),(105,3,20,3000),(106,1,30,15000),
(107,6,10,25000),(108,3,99,2000),(109,2,20,NULL);
INSERT dbo.PracticeEmployees VALUES
(1,'Raj',NULL,10),(2,'Rahul',1,10),(3,'Priya',1,20),
(4,'Amit',2,NULL),(5,'Sneha',2,30),(6,'Kiran',4,30),(7,'Neha',3,20);
INSERT dbo.PracticeShifts VALUES (101,'Morning'),(102,'Evening'),(103,'Night');
