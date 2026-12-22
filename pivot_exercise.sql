Beginner
--1. Pivot total Amount by Region into Laptop and Phone columns. Return one row per Region.
SELECT * FROM [dbo].[lab_OrderStage]
SELECT * FROM [dbo].[lab_OrderFact]
SELECT * FROM [dbo].[lab_Sales]

SELECT Region, [Laptop], [Phone], [Headset]
FROM 
(
SELECT Region, Product, Amount
FROM [dbo].[lab_Sales]
) AS SourceTable
PIVOT
(
SUM(Amount)
FOR  Product IN ([Laptop],[Phone], [Headset])
)AS pivote_table;
--________________________________________________________________________________
--________________________________________________________________________________
--2. Pivot SUM(Units) by Region and Product. Explain why the numbers differ from the Amount pivot.
SELECT Region, [Laptop], [Phone]
FROM
(
SELECT Region, Product, Units
FROM [dbo].[lab_Sales]
) AS SourceTable
PIVOT
(
SUM(Units) 
FOR Product IN ([Laptop], [Phone])) AS Pinottable;
--________________________________________________________________________________
--________________________________________________________________________________
--3. Pivot total Amount by Product across SaleMonth values 2026-01, 2026-02 and 2026-03.
--________________________________________________________________________________
--________________________________________________________________________________
--4. Return monthly Amount columns by Region; display zero instead of NULL for absent combinations.
SELECT Region, ISNULL([2026-01], 0) AS Jan,[2026-02],[2026-03]
FROM
(
SELECT Region, SaleMonth, Amount
FROM lab_Sales
) AS SourceTable
PIVOT
(
SUM(Amount) FOR SaleMonth IN ([2026-01],[2026-02],[2026-03])) AS ptavle
--________________________________________________________________________________
--________________________________________________________________________________
--5. Before writing a PIVOT, manually predict the North/Laptop total for 2026-01 and verify it.
________________________________________________________________________________
________________________________________________________________________________
Intermediate
--6. Produce a Region-by-Month pivot with a GrandTotal column computed from the three month columns.

SELECT Region, COALESCE([2026-01], 0) AS Jan, [2026-02] AS feb, [2026-03] AS march, COALESCE([2026-01],0)+[2026-03]+[2026-02] AS GrantTotal
FROM
(
SELECT Region, SaleMonth, Amount
FROM lab_Sales
)
AS SorceTable
PIVOT(
SUM(Amount) FOR SaleMonth IN ([2026-01],[2026-02],[2026-03])) AS PivotTable
________________________________________________________________________________
________________________________________________________________________________
--7. Pivot average Amount per sale by Region and Product, retaining two decimal places.

________________________________________________________________________________
________________________________________________________________________________
8. Pivot COUNT(SaleID) by Region and Product, then explain what a missing category returns.
________________________________________________________________________________
________________________________________________________________________________
9. Compare conditional aggregation (SUM(CASE...)) with PIVOT for the same Region-by-Product output.
________________________________________________________________________________
________________________________________________________________________________
10. Filter sales to Laptop before pivoting monthly Amount by Region; explain where the filter belongs.
________________________________________________________________________________
________________________________________________________________________________
Advanced
11. Build a pivot with one row per Region and Product, and monthly SUM(Amount) columns. Avoid accidental grouping by SaleID.
________________________________________________________________________________
________________________________________________________________________________
12. Create both monthly Amount and Units metrics in one result. Use a CTE or separate pivots and join them.
________________________________________________________________________________
________________________________________________________________________________
13. Find the Region with the largest March Amount using a pivoted result and deterministic tie handling.
________________________________________________________________________________
________________________________________________________________________________
14. Add a new April row to lab_Sales in your sandbox; explain why a static pivot does not display April automatically.
________________________________________________________________________________
________________________________________________________________________________
15. Explain and demonstrate how NULL, zero, and absent source rows differ after aggregation and pivoting.
