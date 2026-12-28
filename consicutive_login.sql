--Q3. Three Consecutive Login Days
--CTE and Dates | Medium-Hard
--UserLogins(UserID, LoginDate). Find users who logged in on at least three consecutive calendar days.
--Sample input / schema
--(101, 2026-01-01), (101, 2026-01-02),
--(101, 2026-01-03), (102, 2026-01-01),
--(102, 2026-01-03)
--Expected result / success criteria
--UserID 101

WITH LoginStatus1 AS
(
SELECT UserID, LoginDate,LAG(LoginDate) OVER(PARTITION BY UserID) AS day1
FROM UserLogin
),
LoginStatus2 AS
(
LAG(LoginDate, 1) OVER(
    PARTITION BY UserID
    ORDER BY LoginDate
) AS day1,
)
LAG(LoginDate, 2) OVER(
    PARTITION BY UserID
    ORDER BY LoginDate
) AS day2
SELECT DISTINCT UserID
FROM LoginStatus3
WHERE DATEDIFF(Day, day1,day3) = 3

