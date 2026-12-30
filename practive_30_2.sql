--Q01. Second-highest distinct salary
--Difficulty: Medium  |  SQL Server T-SQL
--Employee(EmpID,DeptID,Salary). Return every employee earning the second-highest DISTINCT salary within each department. 
--Sample salaries dept 10: 90,80,80,70 -> both 80 rows. Departments with <2 distinct salaries return none.

WITH Emp_summary AS
(
SELECT EmpID, DeptID, Salary, DENSE_RANK() OVER(PARTITION BY DeptID ORDER BY Salary DESC) AS Salary_Rank
FROM Employees
)
SELECT EmpID, DeptID, Salary
FROM Emp_summary
WHERE Salary_Rank = 2

--Approach / edge cases: __________________________________________________
--Q02. Three consecutive login dates
--Difficulty: Hard  |  SQL Server T-SQL
--UserLogins(UserID,LoginDate). Return users with at least 3 consecutive calendar dates of login. 
--Duplicate same-day logins must not inflate streaks. Example user 1 on Jan 1,2,3 -> include; user 2 on Jan 1,3,4 -> exclude.
WITH login_Summary1 AS
(
SELECT UserID, LoginDate, LAG(LoginDate)OVER (PARTITION BY UserID ORDER BY LoginDate) AS day2
),
login_summary2 AS
(
SELECT UserID, LoginDate,day2,  LAG(LoginDate, 2)OVER (PARTITION BY UserID ORDER BY LoginDate) AS day3
FROM login_Summary1
)
SELECT UserID
FROM login_summary2
WHERE DATEDIFF(DAY, LoginDate, day2) = 1 AND DATEDIFF(DAY, day2, day3) = 1
--Approach / edge cases: __________________________________________________
--Q03. Delete duplicate emails
--Difficulty: Medium  |  SQL Server T-SQL
--Employees(ID,Email,CreatedDate). Write SQL Server T-SQL to delete duplicates, 
--retaining earliest CreatedDate per Email, then smallest ID on ties. Explain how you would preview rows to delete first.

WITH email_deduplicate AS
(
SELECT ID, Email, CreatedDate, ROW_NUMBER() OVER ( PARTITION BY Email ORDER BY CreatedDate DESC, ID ASC) AS email_rowNum
FROM Employees
)
DELETE FROM email_deduplicate
WHERE email_rowNum > 1

