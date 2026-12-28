SELECT TOP (1000) *
FROM StagingSales
ORDER BY SaleID;

--first batch
INSERT INTO TargetSales (SaleID, Amount)
SELECT TOP (1000) SaleID, Amount
FROM StagingSales
ORDER BY SaleID;

--while loop in batch proccessing 

DECLARE @Batchnumber INT = 1

WHILE @Batchnumber <= 3
BEGIN 
	PRINT 'Proceesing+ @Batchnumber+now';
	SET @Batchnumber = @Batchnumber + 1
END;

DECLARE @BatchSize INT = 200
DECLARE @Totalrow INT = 2000
DECLARE @Processed INT = 0

WHILE @Processed <= @Totalrow
BEGIN 
	SELECT @Processed AS Batch
	SET @Processed = @Processed + @BatchSize
END;

--connecting while with insert

CREATE TABLE StagingSales(SaleID INT  IDENTITY(1,1), Amount INT)
INSERT INTO StagingSales(Amount)
VALUES(100),(200),(300),(400),(500),(600)

SELECT * FROM StagingSales

CREATE TABLE TargetSales(SaleID INT, Amount INT)

DECLARE @Batch INT = 2
DECLARE @LatestsaleID INT = 2
DECLARE @RowNumber INT = 1

WHILE @RowNumber > 0
BEGIN 
	INSERT INTO TargetSales(SaleID, Amount)
	SELECT TOP (@Batch)
		SaleID, Amount
	FROM StagingSales
	WHERE SaleID > @LatestsaleID
	ORDER BY SaleID
	SET @RowNumber = @@ROWCOUNT
	SELECT @LatestsaleID = MAX(SaleID)
	FROM TargetSales;
END

SELECt * FROM TargetSales
TRUNCATE TABLE TargetSales

--Transaction in batch processing

BEGIN TRY
	BEGIN TRANSACTION
	INSERT INTO TargetSales(SaleID, Amount)
	SELECT SaleID, Amount
	FROM StagingSales
	WHERE SaleID BETWEEN 1 AND 2
	COMMIT TRANSACTION
END TRY
BEGIN CATCH
	IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION
	SELECT 
		ERROR_NUMBER() as line,
		ERROR_MESSAGE() AS msg;
	THROW
END CATCH

ALTER TABLE TargetSales
ADD CONSTRAINT pk PRIMARY KEY(SaleID) 
ALTER TABLE TargetSales
ALTER COLUMN SaleID INT NOT NULL



