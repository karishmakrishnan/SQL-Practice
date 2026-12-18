--LEVEL 1 – Beginner (10 Questions)
-- 1) Generate a ROW_NUMBER for all employees ordered by Salary DESC.
-- 2) Generate a ROW_NUMBER for each department ordered by Salary DESC.
-- 3) List employees with ROW_NUMBER but without PARTITION BY. What happens?
-- 4) List employees with RANK based on Salary DESC.
-- 5) List employees with DENSE_RANK based on Salary DESC.
-- 6) For each department, show salary rank using RANK().
-- 7) For each department, show salary rank using DENSE_RANK().
-- 8) Show the difference in output between RANK and DENSE_RANK when salary ties exist.
-- 9) Assign ROW_NUMBER to employees based on EmpID ASC.
-- 10) Find the employee who gets ROW_NUMBER = 1 when ordered by Salary DESC.

-- 1) Generate a ROW_NUMBER for all employees ordered by Salary DESC.
SELECT *,
ROW_NUMBER() OVER(ORDER BY Salary) AS RN
FROM Employees

-- 2) Generate a ROW_NUMBER for each department ordered by Salary DESC.
SELECT *,
ROW_NUMBER() OVER (PARTITION BY Department ORDER BY Salary) AS RN
FROM Employees

-- 3) List employees with ROW_NUMBER but without PARTITION BY. What happens?
SELECT *,
ROW_NUMBER() OVER(ORDER BY EmployeeID) AS RN
FROM Employees

-- 4) List employees with RANK based on Salary DESC.
SELECT *,
RANK() OVER(ORDER BY Salary DESC) AS RN
FROM Employees

-- 5) List employees with DENSE_RANK based on Salary DESC.
SELECT *,
DENSE_RANK() OVER(ORDER BY Salary DESC) AS RN
FROM Employees

-- 6) For each department, show salary rank using RANK().
SELECT *,
RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS Rank_emp
FROM Employees


-- 7) For each department, show salary rank using DENSE_RANK().
SELECT Department, Salary,
DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary) AS RN
FROM Employees

-- 8) Show the difference in output between RANK and DENSE_RANK when salary ties exist.

SELECT *,
RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS RN
FROM Employees
SELECT *,
DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS RN
FROM Employees

SELECT *
FROM (SELECT *,
DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS RN FROM Employees) AS T
WHERE RN = 2

-- 9) Assign ROW_NUMBER to employees based on EmpID ASC.
SELECT *,
ROW_NUMBER() OVER(ORDER BY EmployeeID ASC) AS RN
FROM Employees

-- 10) Find the employee who gets ROW_NUMBER = 1 when ordered by Salary DESC. 

SELECT *
FROM(SELECT *,
ROW_NUMBER() OVER(ORDER BY Salary DESC) AS RN
FROM Employees) AS T
WHERE RN = 1

INSERT INTO Employees
VALUES(11,'VBK', 'IT',71000)

INSERT INTO Employees
VALUES(12,'Kathi', 'HR',71000)

INSERT INTO Employees
VALUES(13,'Krish', 'HR',71000)

INSERT INTO Employees
VALUES(14,'Sham', 'IT',71000)

--LEVEL 2 – Intermediate (10 Questions)
-- 11) For each department, return only the highest-paid employee (use ROW_NUMBER).
-- 12) For each department, return the top 3 highest salaries.
-- 13) Remove duplicates from Employees table using ROW_NUMBER.
-- 14) In each department, find the second-highest salary using ROW_NUMBER.
-- 15) Can an employee have RANK = 1 but DENSE_RANK = 2? Explain.
-- 16) Get all employees who have the third-highest salary (ties allowed).
-- 17) Compare the result of fetching top 5 salaries using ROW_NUMBER vs RANK.
-- 18) Identify departments where two or more employees share the same salary rank (tie detection).
-- 19) For each department, assign DENSE_RANK based on alphabetical order of EmpName.
-- 20) Create pagination to display rows 1–10 by Salary DESC using ROW_NUMBER.

-- 11) For each department, return only the highest-paid employee (use ROW_NUMBER).
SELECT * 
FROM(
SELECT EmployeeName, Department, Salary,
ROW_NUMBER() OVER(PARTITION BY Department ORDER BY Salary DESC) AS highest_paid
FROM Employees) AS T
WHERE T.highest_paid = 1

-- 12) For each department, return the top 3 highest salaries.
SELECT * 
FROM(
SELECT EmployeeName, Department, Salary,
DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS highest_paid
FROM Employees) AS T
WHERE T.highest_paid <= 3

-- 13) Remove duplicates from Employees table using ROW_NUMBER.
SELECT EmployeeName, Department, Salary,
ROW_NUMBER() OVER(PARTITION BY EmployeeID ORDER BY EmployeeName DESC) AS highest_paid
FROM Employees

-- 14) In each department, find the second-highest salary using ROW_NUMBER.
SELECT * 
FROM(
SELECT EmployeeName, Department, Salary,
ROW_NUMBER() OVER(PARTITION BY Department ORDER BY Salary DESC) AS highest_paid
FROM Employees) AS T
WHERE T.highest_paid = 2

-- 15) Can an employee have RANK = 1 but DENSE_RANK = 2? Explain.
--No, because even if there are multiple rank=1 its all in same tie so dense rank will also be 1 but from rank=2 onwards we can see the 
--changes as per number of ties. because rank() will skip position and dense rank will not skip any position per ties.

-- 16) Get all employees who have the third-highest salary (ties allowed).
SELECT * 
FROM(
SELECT EmployeeName, Department, Salary,
DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS highest_paid
FROM Employees) AS T
WHERE T.highest_paid = 3

-- 17) Compare the result of fetching top 5 salaries using ROW_NUMBER vs RANK.
SELECT TOP 5 *
FROM(
SELECT EmployeeName, Department, Salary,
ROW_NUMBER() OVER(ORDER BY Salary DESC) AS highest_paid
FROM Employees) AS T
SELECT TOP 5 *
FROM(
SELECT EmployeeName, Department, Salary,
RANK() OVER(ORDER BY Salary DESC) AS highest_paid
FROM Employees) AS T
--Both gives you the same result but when you look into the row ranking it will be different.

-- 18) Identify departments where two or more employees share the same salary rank (tie detection).
SELECT * 
FROM(
SELECT EmployeeName, Department, Salary,
RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS highest_paid
FROM Employees) AS T
WHERE T.highest_paid <=3

-- 19) For each department, assign DENSE_RANK based on alphabetical order of EmpName.
SELECT * 
FROM(
SELECT EmployeeName, Department, Salary,
DENSE_RANK() OVER(PARTITION BY Department ORDER BY EmployeeName) AS highest_paid
FROM Employees) AS T

-- 20) Create pagination to display rows 1–10 by Salary DESC using ROW_NUMBER.
SELECT TOP 10 *
FROM(
SELECT EmployeeName, Department, Salary,
ROW_NUMBER() OVER(ORDER BY Salary DESC) AS pagination
FROM Employees) AS T

--LEVEL 3 – Advanced (10 Questions)
-- 21) Find employees who have salary RANK = 1 in their department but ROW_NUMBER = 2. When can
-- this happen?
-- 22) Find the lowest-paid employee in each department using DENSE_RANK (without using ORDER
-- BY ASC).
-- 23) Use ROW_NUMBER to identify the latest record per EmpID from a table with timestamps.
-- 24) From a Sales table, show top 2 sales months per employee using RANK.
-- 25) Identify employees in the top 10% of salary within their department using NTILE(10).
-- 26) For each department, compute the difference between highest and second-highest salary using
-- window ranking.
-- 27) For each employee, return only their most urgent project using ROW_NUMBER on project
-- deadlines.
-- 28) Explain why ROW_NUMBER is preferred over MAX + GROUP BY for deduplication in large
-- datasets.
-- 29) Return the top 3 unique salaries using window functions.
-- 30) Use both RANK and ROW_NUMBER in the same query and explain how their outputs differ for tied
-- values.

-- 21) Find employees who have salary RANK = 1 in their department but ROW_NUMBER = 2. When can
-- this happen?
SELECT * 
FROM(
SELECT EmployeeName, Department, Salary,
RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS highest_RANK, ROW_NUMBER() OVER(PARTITION BY Department ORDER BY Salary DESC) AS highest_RN
FROM Employees) AS T
--when we have multiple ties for highest salary RANK will be 1 for all, but row_number will not be same, 
--because it gives unique number for each row

-- 22) Find the lowest-paid employee in each department using DENSE_RANK (without using ORDER
-- BY ASC).
SELECT * 
FROM(
SELECT EmployeeName, Department, Salary,
DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary) AS lowest_paid
FROM Employees) AS T
WHERE lowest_paid = 1

-- 23) Use ROW_NUMBER to identify the latest record per EmpID from a table with timestamps.
SELECT *,
ROW_NUMBER() OVER(ORDER BY created_at DESC) AS T
FROM Employees

-- 24) From a Sales table, show top 2 sales months per employee using RANK.
SELECT *,
DENSE_RANK() OVER(PARTITION BY EMP_ID ORDER BY Sales ASC) AS Rank
FROM Sales
WHERE rank<=2

-- 26) For each department, compute the difference between highest and second-highest salary using
-- window ranking.

