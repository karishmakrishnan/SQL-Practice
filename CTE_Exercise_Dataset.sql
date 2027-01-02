--CREATE DATABASE [CTE_Practice]
--USE CTE_Practice

-- Run in a disposable practice database.
DROP TABLE IF EXISTS dbo.PracticeTransactions;
DROP TABLE IF EXISTS dbo.PracticeEmployees;
DROP TABLE IF EXISTS dbo.PracticeCategories;
DROP TABLE IF EXISTS dbo.PracticeBOM;
DROP TABLE IF EXISTS dbo.PracticeDependencies;
DROP TABLE IF EXISTS dbo.PracticeOrgUnits;
DROP TABLE IF EXISTS dbo.PracticeDailySales;

CREATE TABLE dbo.PracticeEmployees (EmployeeID INT PRIMARY KEY, EmployeeName VARCHAR(40), ManagerID INT NULL);
INSERT INTO dbo.PracticeEmployees VALUES
(1,'Rahul',NULL),(2,'Priya',1),(3,'Arjun',1),(4,'Sneha',2),(5,'Kiran',2),
(6,'Amit',4),(7,'Neha',3),(8,'Vikram',3),(9,'Pooja',6),(10,'Ravi',7);

CREATE TABLE dbo.PracticeTransactions (TransactionID INT PRIMARY KEY, TransactionDate DATE, Amount DECIMAL(10,2));
INSERT INTO dbo.PracticeTransactions VALUES
(101,'2026-01-01',500),(102,'2026-01-03',700),(103,'2026-01-03',200),
(104,'2026-01-06',300),(105,'2026-01-10',400);

CREATE TABLE dbo.PracticeCategories (CategoryID INT PRIMARY KEY, CategoryName VARCHAR(40), ParentCategoryID INT NULL);
INSERT INTO dbo.PracticeCategories VALUES
(1,'All Products',NULL),(2,'Electronics',1),(3,'Home',1),(4,'Computers',2),
(5,'Phones',2),(6,'Laptops',4),(7,'Kitchen',3),(8,'Furniture',3);

CREATE TABLE dbo.PracticeBOM (ParentPart VARCHAR(20), ChildPart VARCHAR(20), QuantityPerParent INT,
 CONSTRAINT PK_PracticeBOM PRIMARY KEY (ParentPart,ChildPart));
INSERT INTO dbo.PracticeBOM VALUES
('BIKE','WHEEL',2),('BIKE','FRAME',1),('WHEEL','RIM',1),('WHEEL','SPOKE',20),
('FRAME','TUBE',3);

CREATE TABLE dbo.PracticeDependencies (TaskID VARCHAR(20), DependsOnTaskID VARCHAR(20),
 CONSTRAINT PK_PracticeDependencies PRIMARY KEY (TaskID,DependsOnTaskID));
INSERT INTO dbo.PracticeDependencies VALUES
('LOAD','EXTRACT'),('TRANSFORM','LOAD'),('REPORT','TRANSFORM'),
('AUDIT','LOAD'),('PUBLISH','REPORT');

CREATE TABLE dbo.PracticeOrgUnits (UnitID INT PRIMARY KEY, UnitName VARCHAR(40), ParentUnitID INT NULL);
INSERT INTO dbo.PracticeOrgUnits VALUES
(1,'HQ',NULL),(2,'South',1),(3,'North',1),(4,'Bengaluru',2),(5,'Kochi',2),(6,'Delhi',3);

CREATE TABLE dbo.PracticeDailySales (SaleDate DATE PRIMARY KEY, Amount DECIMAL(10,2));
INSERT INTO dbo.PracticeDailySales VALUES
('2026-01-01',100),('2026-01-03',150),('2026-01-06',80),('2026-01-10',120);

 