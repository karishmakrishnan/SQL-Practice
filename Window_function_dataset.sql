-- ==========================================
-- TABLE 1: SalesOrders
-- ==========================================

CREATE TABLE SalesOrders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    CustomerName VARCHAR(50),
    OrderDate DATE,
    Amount DECIMAL(12,2)
);

INSERT INTO SalesOrders
(OrderID, CustomerID, CustomerName, OrderDate, Amount)
VALUES
(101, 1, 'Rahul', '2026-12-01', 1000),
(102, 1, 'Rahul', '2026-12-03', 2500),
(103, 1, 'Rahul', '2026-12-05', 2500),
(104, 1, 'Rahul', '2026-12-08', 4000),
(105, 2, 'Priya', '2026-12-01', 3000),
(106, 2, 'Priya', '2026-12-02', 5000),
(107, 2, 'Priya', '2026-12-04', 5000),
(108, 2, 'Priya', '2026-12-07', 2000),
(109, 3, 'Amit', '2026-12-02', 1500),
(110, 3, 'Amit', '2026-12-06', 1500),
(111, 4, 'Neha', '2026-12-03', 7000),
(112, 4, 'Neha', '2026-12-09', 900);


-- ==========================================
-- TABLE 2: DailySales
-- ==========================================

CREATE TABLE DailySales
(
    SaleDate DATE PRIMARY KEY,
    Revenue DECIMAL(12,2)
);

INSERT INTO DailySales
(SaleDate, Revenue)
VALUES
('2026-12-01', 10000),
('2026-12-02', 15000),
('2026-12-03', 20000),
('2026-12-04', 12000),
('2026-12-05', 18000),
('2026-12-06', 16000);


-- ==========================================
-- TABLE 3: EmployeeSalaries
-- ==========================================

CREATE TABLE EmployeeSalaries
(
    EmployeeID INT PRIMARY KEY,
    Department VARCHAR(50),
    EmployeeName VARCHAR(50),
    Salary DECIMAL(12,2)
);

INSERT INTO EmployeeSalaries
(EmployeeID, Department, EmployeeName, Salary)
VALUES
(1, 'Data', 'Anika', 80000),
(2, 'Data', 'Vikram', 95000),
(3, 'Data', 'Meera', 95000),
(4, 'Data', 'Ishaan', 65000),
(5, 'DBA', 'Sara', 90000),
(6, 'DBA', 'Dev', 90000),
(7, 'DBA', 'Rohan', 70000);


-- ==========================================
-- TABLE 4: PipelineRuns
-- ==========================================

CREATE TABLE PipelineRuns
(
    RunID INT PRIMARY KEY,
    PipelineName VARCHAR(100),
    RunDate DATE,
    DurationMin INT,
    Status VARCHAR(20)
);

INSERT INTO PipelineRuns
(RunID, PipelineName, RunDate, DurationMin, Status)
VALUES
(1, 'OrdersETL', '2026-12-01', 30, 'Success'),
(2, 'OrdersETL', '2026-12-02', 45, 'Success'),
(3, 'OrdersETL', '2026-12-03', 25, 'Failed'),
(4, 'OrdersETL', '2026-12-04', 50, 'Success'),
(5, 'CustomerSync', '2026-12-01', 20, 'Success'),
(6, 'CustomerSync', '2026-12-03', 35, 'Failed'),
(7, 'CustomerSync', '2026-12-05', 15, 'Success');


-- ==========================================
-- VERIFY ALL TABLE DATA
-- ==========================================

SELECT * FROM SalesOrders ORDER BY OrderID;

SELECT * FROM DailySales ORDER BY SaleDate;

SELECT * FROM EmployeeSalaries ORDER BY EmployeeID;

SELECT * FROM PipelineRuns ORDER BY RunID;