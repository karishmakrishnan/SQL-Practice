--creating an ETL_checkpoint
CREATE TABLE ETL_CheckPoint
(
	JobName VARCHAR(100) PRIMARY KEY,
	LastProcessedID INT,
	LastUpdated DATETIME2
)
INSERT INTO ETL_CheckPoint
(JobName, LastProcessedID,LastUpdated)
Values
(
'Sales_ETL',
0,
SYSDATETIME()
)
SELECT * FROM ETL_CheckPoint

UPDATE ETL_CheckPoint
SET LastProcessedID = 2,
LastUpdated = SYSUTCDATETIME()
WHERE JobName = 'Sales_ETL'

--building our restartable ETL checkpoint stored procedure

DECLARE @lastprocessedID INT
SELECT @lastprocessedID = LastProcessedID 
FROM ETL_CheckPoint
WHERE JobName = 'Sales_ETL'

PRINT @lastprocessedID

CREATE OR ALTER PROCEDURE usp_LoadSalesBatch
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @BatchSize INT = 2;
    DECLARE @LastProcessedID INT;
    DECLARE @NewLastID INT;
    DECLARE @RowsInserted INT = 1;

    SELECT @LastProcessedID = LastProcessedID
    FROM ETL_Checkpoint
    WHERE JobName = 'Sales_ETL';

    IF @LastProcessedID IS NULL
        THROW 50001, 'Sales_ETL checkpoint is missing.', 1;

    WHILE @RowsInserted > 0
    BEGIN
        BEGIN TRY
            BEGIN TRANSACTION;

            DECLARE @Batch TABLE
            (
                SaleID INT PRIMARY KEY,
                Amount DECIMAL(10,2)
            );

            DELETE FROM @Batch;

            INSERT INTO @Batch (SaleID, Amount)
            SELECT TOP (@BatchSize) SaleID, Amount
            FROM StagingSales
            WHERE SaleID > @LastProcessedID
            ORDER BY SaleID;

            SET @RowsInserted = @@ROWCOUNT;

            IF @RowsInserted > 0
            BEGIN
                INSERT INTO TargetSales (SaleID, Amount)
                SELECT SaleID, Amount
                FROM @Batch;

                SELECT @NewLastID = MAX(SaleID)
                FROM @Batch;

                UPDATE ETL_Checkpoint
                SET LastProcessedID = @NewLastID,
                    LastUpdated = SYSDATETIME()
                WHERE JobName = 'Sales_ETL';

                SET @LastProcessedID = @NewLastID;
            END;

            COMMIT TRANSACTION;
        END TRY
        BEGIN CATCH
            IF @@TRANCOUNT > 0
                ROLLBACK TRANSACTION;

            THROW;
        END CATCH;
    END;
END;