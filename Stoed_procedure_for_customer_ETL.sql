CREATE OR ALTER PROCEDURE usp_LoadCustomerETL
	@BatchID INT,
	@InsertedRow INT OUTPUT
AS 
BEGIN
	SET NOCOUNT ON
	SET XACT_ABORT ON

	DECLARE @AuditID INT
	DECLARE @ErrorMessage VARCHAR(4000)

	SET @InsertedRow = 0

	INSERT INTO ETL_AuditLog_Practice
	(
		BatchID,
		ProcedureName,
		StartTime,
		ExecutionStatus
	)
	VALUES
	(
		@BatchID,
		'usp_LoadCustomerETL',
		SYSUTCDATETIME(),
		'Running'
	)
	SET @AuditID = SCOPE_IDENTITY()

	BEGIN TRY
		BEGIN TRANSACTION
			INSERT INTO DimCustomer_ETL
			(
				CustomerID,CustomerName, City
			)
			SELECT 
				S.CustomerID, S.CustomerName, S.City
			FROM StgCustomer_ETL S
			WHERE NOT EXISTS
			(
				SELECT 1 
				FROM DimCustomer_ETL T
				WHERE T.CustomerID = S.CustomerID
			)
			SET @InsertedRow = @@ROWCOUNT

		COMMIT TRANSACTION
        UPDATE ETL_AuditLog_Practice
        SET
            EndTime = SYSUTCDATETIME(),
            RecordsInserted = @InsertedRow,
            ExecutionStatus = 'Success'
        WHERE AuditID = @AuditID;

        RETURN 0;
	END TRY

		BEGIN CATCH
        -- Step 6: Rollback if needed
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        SET @ErrorMessage = ERROR_MESSAGE();

        -- Step 7: Log failure
        UPDATE ETL_AuditLog_Practice
        SET
            EndTime = SYSUTCDATETIME(),
            RecordsInserted = 0,
            ExecutionStatus = 'Failed',
            ErrorMessage = @ErrorMessage
        WHERE AuditID = @AuditID;

        THROW;

	END CATCH
END

--Executing the SP

DECLARE @Count INT
DECLARE @Status INT

EXEC @Status = usp_LoadCustomerETL
	@BatchID = 12324,
	@InsertedRow = @Count OUTPUT

SELECT @Status AS ExecutionStatus, @Count AS InsertedRow
SELECT * FROM ETL_AuditLog_Practice