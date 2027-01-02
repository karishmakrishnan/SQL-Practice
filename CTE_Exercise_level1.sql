--01. Generate integers
--Task: Generate 1 through 20 using a recursive CTE.
--Expected / validation: 20 rows; first = 1, last = 20; ascending.
WITH Genetate_Integer AS
(

SELECT 1 AS Number

UNION ALL

SELECT Number + 1 
FROM Genetate_Integer
WHERE Number < 20

)

SELECT * FROM Genetate_Integer;



--SQL / notes: __________________________________________________________
--02. Even numbers
--Task: Generate even numbers from 2 through 30.
--Expected / validation: 15 rows; 2,4,...,30.
--SQL / notes: ______
WITH Generate_Even_Numbers AS
(
SELECT 2 AS Num

UNION ALL

SELECT Num + 2
FROM Generate_Even_Numbers
WHERE Num < 30
)
SELECT * FROM Generate_Even_Numbers;
--03. Multiplication sequence
--Task: Start at 3; repeatedly multiply by 2 while the next value is <= 100.
--Expected / validation: 3,6,12,24,48,96.

WITH start_3 AS
(
SELECT 3 AS Num

UNION ALL

SELECT Num * 2
FROM start_3
WHERE Num < 100
)
SELECT * FROM start_3;

--SQL / notes: __________________________________________________________
--04. Descending counter
--Task: Generate integers from 10 down to 1.
--Expected / validation: 10 rows, descending.
WITH Decending AS
(
SELECT 10 AS NUM

UNION ALL

SELECT NUM - 1
FROM Decending
WHERE NUM > 1
)
SELECT * FROM Decending;


--SQL / notes: __________________________________________________________
--05. Calendar generation				
--Task: Generate all dates from 2026-01-01 to 2026-01-15 inclusive.
--Expected / validation: 15 distinct DATE values.
WITH Date_add AS
(
SELECT CAST('2026-01-01' AS DATE) AS DDays

UNION ALL

SELECT DATEADD(DAY, 1, CAST(DDays AS DATE) )
FROM Date_add
WHERE CAST(DDays AS DATE) < CAST('2026-01-15' AS DATE)
)
SELECT * FROM Date_add;

--SQL / notes: __________________________________________________________
--06. Week starts
--Task: Generate every Monday from 2026-01-05 through 2026-02-02.
--Expected / validation: 2026-01-05, 12, 19, 26, 2026-02-02.
--SQL / notes: __________________________________________________________
WITH Date_add AS
(
SELECT CAST('2026-01-05' AS DATE) AS DDays

UNION ALL

SELECT DATEADD(DAY, 7, CAST(DDays AS DATE) )
FROM Date_add
WHERE CAST(DDays AS DATE) < CAST('2026-02-02' AS DATE)
)
SELECT * FROM Date_add