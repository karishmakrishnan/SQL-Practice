--What is ETL logging?

--ETL logging means recording information about each pipeline or data-load execution.

--For example:

--When did the ETL process start?
--When did it finish?
--Did it succeed or fail?
--How many records were processed?
--What error occurred?

CREATE TABLE ETL_AuditLog
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    ProcedureName VARCHAR(100),
    StartTime DATETIME2,
    EndTime DATETIME2,
    RecordsInserted INT,
    ExecutionStatus VARCHAR(20),
    ErrorMessage VARCHAR(4000)
);

INSERT INTO ETL_AuditLog
(
    ProcedureName,
    StartTime,
    ExecutionStatus
)
VALUES
(
    'usp_LoadCustomers',
    SYSUTCDATETIME(),
    'Running'
);

SELECT * FROM ETL_AuditLog

UPDATE ETL_AuditLog
SET
    EndTime = SYSUTCDATETIME(),
    RecordsInserted = 500,
    ExecutionStatus = 'Success'
WHERE AuditID = 1;

UPDATE ETL_AuditLog
SET
    EndTime = SYSUTCDATETIME(),
    ExecutionStatus = 'Failed',
    ErrorMessage = 'Duplicate customer ID'
WHERE AuditID = 1;

