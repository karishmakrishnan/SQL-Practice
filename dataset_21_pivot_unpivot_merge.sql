DROP TABLE IF EXISTS dbo.lab_Sales;
DROP TABLE IF EXISTS dbo.lab_MonthlyTargets;
DROP TABLE IF EXISTS dbo.lab_EmployeeMetrics;
DROP TABLE IF EXISTS dbo.lab_CustomerSource;
DROP TABLE IF EXISTS dbo.lab_CustomerTarget;
DROP TABLE IF EXISTS dbo.lab_OrderStage;
DROP TABLE IF EXISTS dbo.lab_OrderFact;
GO
CREATE TABLE dbo.lab_Sales
 (SaleID int PRIMARY KEY, Region varchar(20), Product varchar(20),
  SaleMonth char(7), Amount decimal(12,2), Units int);
INSERT INTO dbo.lab_Sales VALUES
 (1,'North','Laptop','2026-01',1200,2),
 (2,'North','Phone','2026-01',800,4),
 (3,'South','Laptop','2026-01',900,1),
 (4,'South','Phone','2026-02',600,3),
 (5,'North','Laptop','2026-02',1500,3),
 (6,'East','Phone','2026-02',700,2),
 (7,'East','Laptop','2026-03',1100,2),
 (8,'North','Phone','2026-03',950,5),
 (9,'South','Laptop','2026-03',1250,2),
 (10,'North','Laptop','2026-01',300,1);
CREATE TABLE dbo.lab_MonthlyTargets
 (Region varchar(20) PRIMARY KEY, Jan decimal(12,2) NULL,
  Feb decimal(12,2) NULL, Mar decimal(12,2) NULL);
INSERT INTO dbo.lab_MonthlyTargets VALUES
 ('North',3000,3200,3500),('South',1800,NULL,2200),
 ('East',NULL,1600,1900);
CREATE TABLE dbo.lab_EmployeeMetrics
 (EmpID int PRIMARY KEY, Dept varchar(20), Q1 int NULL,
  Q2 int NULL, Q3 int NULL, Q4 int NULL);
INSERT INTO dbo.lab_EmployeeMetrics VALUES
 (101,'IT',80,85,90,88),(102,'IT',70,NULL,82,91),
 (103,'HR',65,75,NULL,78),(104,'Finance',90,92,94,96);
CREATE TABLE dbo.lab_CustomerSource
 (CustomerID int, CustomerName varchar(50), City varchar(30),
  Email varchar(80), ModifiedAt datetime2(0));
INSERT INTO dbo.lab_CustomerSource VALUES
 (1,'Asha','Bengaluru','asha@example.com','2026-03-10'),
 (2,'Rahul','Hyderabad','rahul@example.com','2026-03-12'),
 (4,'Neha','Pune','neha@example.com','2026-03-13');
CREATE TABLE dbo.lab_CustomerTarget
 (CustomerID int PRIMARY KEY, CustomerName varchar(50),
  City varchar(30), Email varchar(80), ModifiedAt datetime2(0),
  IsActive bit NOT NULL DEFAULT 1);
INSERT INTO dbo.lab_CustomerTarget VALUES
 (1,'Asha','Bengaluru','asha@example.com','2026-03-01',1),
 (2,'Rahul','Mumbai','rahul@example.com','2026-03-01',1),
 (3,'Priya','Chennai','priya@example.com','2026-03-01',1);
CREATE TABLE dbo.lab_OrderStage
 (OrderID int, CustomerID int, Amount decimal(12,2), Status varchar(20));
INSERT INTO dbo.lab_OrderStage VALUES
 (501,1,100,'Paid'),(502,2,250,'Shipped'),(504,4,400,'New');
CREATE TABLE dbo.lab_OrderFact
 (OrderID int PRIMARY KEY, CustomerID int, Amount decimal(12,2), Status varchar(20));
INSERT INTO dbo.lab_OrderFact VALUES
 (501,1,100,'Paid'),(502,2,200,'New'),(503,3,150,'Paid');
