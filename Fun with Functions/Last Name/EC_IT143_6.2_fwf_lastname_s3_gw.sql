/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_lastname_s3_gw
PURPOSE: Display ContactName values before extracting last names.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
This ad hoc query displays the combined contact names for analysis.
******************************************************************************************************************
*/

-- Q: How to extract last name from ContactName?

-- A: Well, here is your problem...
-- ContactName = Maria Anders -> Anders

SELECT t.ContactName
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;