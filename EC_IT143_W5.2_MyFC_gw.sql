/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_MyFC_gw
PURPOSE: Analyze the MyFC soccer community dataset by examining player positions, team registrations, and
         player salary comparisons across teams.

MODIFICATION LOG:
Ver      Date        Author              Description
-----   ----------   ----------------    -------------------------------------------------------------------------------
1.0     11/29/2026   GODSTIME WOZUAME    1. Created this script for EC IT143 Week 5.2 My Communities Analysis.

RUNTIME:
0m 1.25s

NOTES:
This script answers four questions about the MyFC soccer community dataset using SQL queries.
It examines player distribution by position, player assignments, salary comparisons across teams,
and the number of players registered under each team identifier.

******************************************************************************************************************/

USE MyFC;
GO

-- ============================================================
-- QUESTION 1
-- How do actual player numbers compare with position targets?
-- Original author: Godstime Wozuame
-- ============================================================

SELECT
    pos.p_name AS Position,
    pos.p_target AS Target_Players,
    COUNT(pl.pl_id) AS Actual_Players,
    COUNT(pl.pl_id) - pos.p_target AS Difference
FROM tblPositionDim AS pos
LEFT JOIN tblPlayerDim AS pl
    ON pos.p_id = pl.p_id
GROUP BY
    pos.p_name,
    pos.p_target
ORDER BY
    Actual_Players DESC;
GO


-- ============================================================
-- QUESTION 2
-- Which players are assigned to each playing position,
-- and what shirt numbers do they use?
-- Original author: Godstime Wozuame
-- ============================================================

SELECT
    pl.pl_name AS Player_Name,
    pl.pl_num AS Shirt_Number,
    pos.p_name AS Position,
    pos.p_code AS Position_Code
FROM tblPlayerDim AS pl
INNER JOIN tblPositionDim AS pos
    ON pl.p_id = pos.p_id
ORDER BY
    pos.p_name,
    pl.pl_num;
GO


-- ============================================================
-- QUESTION 3
-- How would you use SQL to compare players' salaries
-- across different teams in the MYFC dataset?
-- Original author: PAAKOW SHOLA AKIWANDEY-FRANCIS
-- ============================================================

SELECT
    t.t_code AS Team_Code,
    COUNT(p.pl_id) AS Number_of_Players,
    AVG(f.mtd_salary) AS Average_Player_Salary,
    SUM(f.mtd_salary) AS Total_Team_Salary
FROM tblPlayerDim AS p
INNER JOIN tblTeamDim AS t
    ON p.t_id = t.t_id
INNER JOIN tblPlayerFact AS f
    ON p.pl_id = f.pl_id
WHERE f.as_of_date = '2019-12-31'
GROUP BY
    t.t_code
ORDER BY
    Average_Player_Salary DESC;
GO


-- ============================================================
-- QUESTION 4
-- How many players are registered under each team identifier,
-- and which players belong to each team?
-- Original author: Godstime Wozuame
-- ============================================================

SELECT
    t.t_code AS Team_Code,
    COUNT(p.pl_id) AS Number_of_Players,
    STRING_AGG(p.pl_name, ', ') AS Players
FROM tblTeamDim AS t
LEFT JOIN tblPlayerDim AS p
    ON t.t_id = p.t_id
GROUP BY
    t.t_code
ORDER BY
    Number_of_Players DESC;
GO