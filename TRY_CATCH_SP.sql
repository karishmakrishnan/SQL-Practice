BEGIN TRY

    -- SQL statements

END TRY

BEGIN CATCH

    -- Error handling statements

END CATCH;

BEGIN TRY
	PRINT 'ETL Started'

	SELECT 10/0
	PRINT 'ETL Finished'
END TRY
BEGIN CATCH
     PRINT 'ERROR OCCURED!!!'
END CATCH

--using error fuction in catch

BEGIN TRY
	PRINT 'ETL Started'
	SELECT 10/0
	PRINT 'ETL Ended'
END TRY
BEGIN CATCH
	SELECT 
		ERROR_LINE() AS Error_lines,
		ERROR_MESSAGE() AS Error_msg,
		ERROR_NUMBER() AS Error_num
END CATCH


---TRY CATCH inside a sp

CREATE OR ALTER PROCEDURE usp_testerror
AS 
BEGIN 
	BEGIN TRY
		PRINT 'ETL STARTED'
		SELECT 10/0
		PRINT 'ETL Finished'
	END TRY
	BEGIN CATCH
		SELECT ERROR_LINE() as line,
		ERROR_NUMBER() AS number,
		ERROR_PROCEDURE() as sp,
		ERROR_MESSAGE() as msg
	END CATCH
END;

EXEC usp_testerror