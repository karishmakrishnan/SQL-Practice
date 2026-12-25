CREATE PROCEDURE sp_name
AS 
BEGIN 
SELECT * FROM StgCust
END

EXEC sp_name;

--sp with input parameter

CREATE PROCEDURE usp_GetCustomer
	@City VARCHAR(30)
AS
BEGIN 
SELECT CustomerName, City 
FROM DimCustomer2
WHERE City = @City
END

EXEC usp_GetCustomer @City = 'Bengaluru'

--real world etl
CREATE PROCEDURE usp_GetOrdersByStatus
    @Status VARCHAR(20)
AS
BEGIN
    SELECT
        OrderID,
        CustomerID,
        OrderAmount,
        OrderStatus
    FROM Orders
    WHERE OrderStatus = @Status;
END;
--1
CREATE PROCEDURE usp_GetEmployeeByDepartment​‌
      @Department VARCHAR(30)​‌
AS 
BEGIN​‌
SELECT EmployeeID, EmployeeName, Department​‌
FROM Employees​‌
WHERE Department = @Department​‌
END;

--multiple input
CREATE PROCEDURE usp_GetEmployees
    @Department VARCHAR(30),
    @City VARCHAR(50)
AS
BEGIN
    SELECT
        EmployeeID,
        EmployeeName,
        Department,
        City
    FROM Employees
    WHERE Department = @Department
      AND City = @City;
END;

CREATE PROCEDURE usp_GetCustomer_mu
	@City VARCHAR(30),
	@Name VARCHAR(30)
AS
BEGIN 
SELECT CustomerName, City 
FROM DimCustomer2
WHERE City = @City AND
CustomerName = @Name

END
EXEC usp_GetCustomer_mu @City = 'Bengaluru', @Name = 'Karishma'
--default parameter
CREATE OR ALTER PROCEDURE usp_GetEmployees
    @Department VARCHAR(30),
    @City VARCHAR(50) = NULL
AS
BEGIN
    SELECT
        EmployeeID,
        EmployeeName,
        Department,
        City
    FROM Employees
    WHERE Department = @Department
      AND (@City IS NULL OR City = @City);
END;
--output parameter
CREATE PROCEDURE usp_GetCustomerCount
    @TotalCustomers INT OUTPUT
AS
BEGIN
    SELECT @TotalCustomers = COUNT(*)
    FROM Customers;
END;

--executing it
DECLARE @Result INT;

EXEC usp_GetCustomerCount
    @TotalCustomers = @Result OUTPUT;

SELECT @Result AS TotalCustomers;

CREATE PROCEDURE usp_CountOrders
    @OrderCount INT OUTPUT
AS
BEGIN
    SELECT @OrderCount = COUNT(*)
    FROM Orders;
END;
--calling sp
DECLARE @Total INT;

EXEC usp_CountOrders
    @OrderCount = @Total OUTPUT;

SELECT @Total;

--return in sp
CREATE PROCEDURE usp_CheckETLStatus
AS
BEGIN
    PRINT 'ETL execution started';

    RETURN 0; --immediately terminates the sp

    PRINT 'ETL execution completed';
END;

DECLARE @Status INT;

EXEC @Status = usp_CheckETLStatus;

SELECT @Status AS ExecutionStatus;

CREATE PROCEDURE usp_ValidateStaging
AS
BEGIN
    IF NOT EXISTS
    (
        SELECT 1
        FROM StgCustomer
    )
    BEGIN
        PRINT 'No records available for processing';

        RETURN 1;
    END;

    PRINT 'Staging validation successful';

    RETURN 0;
END;
DECLARE @Status INT;

EXEC @Status = usp_ValidateStaging;

SELECT @Status AS StatusCode;

--combination of return and output
CREATE PROCEDURE usp_ProcessBatch
    @InsertedRows INT OUTPUT
AS
BEGIN
    SET @InsertedRows = 500;

    RETURN 0;
END;

DECLARE @Count INT;
DECLARE @Status INT;

EXEC @Status = usp_ProcessBatch
    @InsertedRows = @Count OUTPUT;

SELECT
    @Status AS StatusCode,
    @Count AS InsertedRows;