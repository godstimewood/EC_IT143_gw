/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_Simpsons_gw
PURPOSE: Analyze the Simpsons consumer community dataset by examining spending categories, card member
         debit and credit transactions, monthly spending patterns, and department spending.

MODIFICATION LOG:
Ver      Date        Author             Description
-----   ----------   ----------------   -------------------------------------------------------------------------------
1.0     11/29/2026   GODSTIME WOZUAME   1. Created this script for EC IT143 Week 5.2 My Communities Analysis.

RUNTIME:
0m 1s

NOTES:
This script answers four questions about the Simpsons consumer community dataset using SQL queries.
It examines transaction totals by category, debit and credit totals by card member, monthly transaction
activity, and spending patterns across departments.

******************************************************************************************************************/

USE Simpsons;
GO


-- ============================================================
-- QUESTION 1
-- Which spending categories account for the greatest
-- total amount in Planet_Express?
-- Original author: Godstime Wozuame
-- ============================================================

SELECT
    Category,
    COUNT(*) AS Transaction_Count,
    SUM(Amount) AS Category_Total
FROM Planet_Express
GROUP BY
    Category
ORDER BY
    Category_Total DESC;
GO


-- ============================================================
-- QUESTION 2
-- How do debit and credit totals differ for each card member
-- in FBS_Viza_Costmo?
-- Original author: Godstime Wozuame
-- ============================================================

SELECT
    Member_Name,
    SUM(Debit) AS Total_Debit,
    SUM(Credit) AS Total_Credit,
    SUM(Debit) - SUM(Credit) AS Net_Difference
FROM FBS_Viza_Costmo
GROUP BY
    Member_Name
ORDER BY
    Member_Name;
GO


-- ============================================================
-- QUESTION 3
-- How does transaction activity in Planet_Express
-- change from month to month?
-- Original author: Godstime Wozuame
-- ============================================================

SELECT
    YEAR(Date) AS Transaction_Year,
    MONTH(Date) AS Transaction_Month,
    DATENAME(MONTH, Date) AS Month_Name,
    COUNT(*) AS Transaction_Count,
    SUM(Amount) AS Monthly_Total
FROM Planet_Express
GROUP BY
    YEAR(Date),
    MONTH(Date),
    DATENAME(MONTH, Date)
ORDER BY
    Transaction_Year,
    Transaction_Month;
GO


-- ============================================================
-- QUESTION 4
-- When joining Family_Data and Planet_Express, which
-- Department has the highest total Amount spent, and which
-- Category makes up the largest portion of its spending?
-- Original author: CECILIA CHIMBWA
-- ============================================================

WITH DepartmentSpending AS
(
    SELECT
        f.Department,
        SUM(p.Amount) AS Total_Spending
    FROM Family_Data AS f
    INNER JOIN Planet_Express AS p
        ON UPPER(LTRIM(RTRIM(f.Name))) =
           UPPER(LTRIM(RTRIM(p.Card_Member)))
    GROUP BY
        f.Department
),
CategorySpending AS
(
    SELECT
        f.Department,
        p.Category,
        SUM(p.Amount) AS Category_Total
    FROM Family_Data AS f
    INNER JOIN Planet_Express AS p
        ON UPPER(LTRIM(RTRIM(f.Name))) =
           UPPER(LTRIM(RTRIM(p.Card_Member)))
    GROUP BY
        f.Department,
        p.Category
)
SELECT TOP 1
    d.Department,
    d.Total_Spending,
    c.Category,
    c.Category_Total
FROM DepartmentSpending AS d
INNER JOIN CategorySpending AS c
    ON d.Department = c.Department
WHERE d.Department =
(
    SELECT TOP 1 Department
    FROM DepartmentSpending
    ORDER BY Total_Spending DESC
)
ORDER BY
    c.Category_Total DESC;
GO