/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_lastname_s4_gw
PURPOSE: Research and test a solution for extracting last names from ContactName.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
Research source:
https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name

The RIGHT(), REVERSE(), and CHARINDEX() functions are used to extract
the last name from the ContactName column.
******************************************************************************************************************
*/

-- Q: How to extract last name from ContactName?

-- A: Well, here is your problem...
-- ContactName = Maria Anders -> Anders

-- Google search:
-- "How to extract first name and last name from combined name SQL"

-- Research URL:
-- https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name

SELECT t.ContactName
     , RIGHT(t.ContactName, CHARINDEX(' ', REVERSE(t.ContactName) + ' ') - 1) AS last_name
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;