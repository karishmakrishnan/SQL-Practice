--Q1. Second Highest Distinct Salary per Department
--Window Functions | Medium
--Employee(EmpID, DeptID, Salary). Return all employees earning the second-highest distinct salary in each department.
--Sample input / schema
--EmpID | DeptID | Salary
--1 | 10 | 50000
--2 | 10 | 70000
--3 | 10 | 60000
--4 | 20 | 80000
--5 | 20 | 90000
--6 | 20 | 80000
--Expected result / success criteria
--EmpID 3 (Dept 10, 60000); EmpID 4 and 6 (Dept 20, 80000).

WITH Salary_Summary AS(

SELECT EmpID, DeptID, Salary, DENSE_RANK () OVER(PARTITION BY DeptID ORDER BY Salary DESC) AS Salary_rank
FROM Employee
)
SELECT EmpID, DeptID, Salary AS Second_Highest
FROM Salary_Summary
WHERE Salary_rank = 2