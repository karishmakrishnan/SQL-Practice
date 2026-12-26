--CDC
--Capture changes mada to the database table
--Inser, update, Delete
--once we enable cdc for that perticular table change table will be created
-- customer--> customer_CT(change table after enabling CDC)
--

USE SCD
--enabling cdcd
EXEC sys.sp_cdc_enable_db

--enabling cdc for table
EXEC sys.sp_cdc_enable_table
	@source_schema = 'dbo',
	@source_name = 'SourceCustomers',
	@role_name = NULL

SELECT name, is_cdc_enabled
FROM sys.databases
WHERE name = 'SCD'

SELECT name,is_tracked_by_cdc
FROM sys.tables
WHERE name = 'SourceCustomers'

SELECT * FROM [cdc].[dbo_SourceCustomers_CT]

INSERT INTO SourceCustomers
VALUES
(105,'Ravi', 'Pune','2026-12-26'),
(106,'Priyari', 'Bengaluru','2026-12-20'),
(107,'Snehali', 'Chennai','2026-12-27')

SELECT sys.fn_cdc_get_min_lsn(dbo_SourceCustomers)
SELECT sys.fn_cdc_get_max_lsn();

UPDATE SourceCustomers
SET City = 'Delhi'
WHERE CustomerID = 105

DELETE FROM SourceCustomers
WHERE CustomerID = 107

CREATE TABLE CDC_Checkpoint
(
 JobName VARCHAR(100) PRIMARY KEY,
 LastProcessedLSN BINARY(10)
 )

 DECLARE @LastProcessedLSN BINARY(10);
 DECLARE @FromLSN BINARY(10)
 DECLARE @ToLSN BINARY(10)
 DECLARE @MinLSN BINARY(10)

 SELECT @LastProcessedLSN = LastProcessedLSN 
 FROM CDC_Checkpoint
 WHERE JobName = 'Customer_CDC_ETL'

 SET @MinLSN = sys.fn_cdc_get_min_lsn('dbo_Customers');
 SET @ToLSN = sys.fn_cdc_get_max_lsn();

 IF @LastProcessedLSN IS NULL
BEGIN 
		THROW 50001, 'Last processed LSN is missing',1;
END

IF @LastProcessedLSN < @MinLSN
BEGIN
		 THROW 50002, 'CDC CHECK point is outside the retention',1;
END

SET @FromLSN = sys.fn_cdc_increment_lsn(@LastProcessedLSN);

IF @FromLSN <= @ToLSN
BEGIN
    SELECT *
    FROM cdc.fn_cdc_get_all_changes_dbo_Customers
    (
        @FromLSN,
        @ToLSN,
        'all'
    );
END;

ALTER DATABASE Test
SET CHANGE_TRACKING = ON
(
    CHANGE_RETENTION = 2 DAYS,
    AUTO_CLEANUP = ON
);

ALTER TABLE [dbo].[lab_Sales]
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = ON);
