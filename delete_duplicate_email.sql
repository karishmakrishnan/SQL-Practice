--Q4. Delete Duplicate Emails
--Deduplication | Medium
--Employees(ID, Email, CreatedDate). Delete duplicate email rows, keeping the earliest CreatedDate; if tied, keep the smallest ID.
--Sample input / schema
--(1, a@gmail.com, 2026-01-01)
--(2, b@gmail.com, 2026-01-02)
--(3, a@gmail.com, 2026-01-03)
--(4, b@gmail.com, 2026-01-04)
--Expected result / success criteria
--Keep IDs 1 and 2.

WITH Deduplicate_table AS
(
SELECT ID, Email, CreatedDate, ROW_NUMBER() OVER(PARTITION BY Email ORDER BY CreatedDate ASC, ID, ASC) AS Deduplicate
FROM Employee
)
DELETE FROM Deduplicate_table
WHERE Deduplicate > 1