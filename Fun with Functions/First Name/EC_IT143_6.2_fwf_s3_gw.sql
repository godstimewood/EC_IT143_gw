/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s3_gw
PURPOSE: Retrieve customer contact names to investigate how to extract first names.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
This query retrieves ContactName from the W3Schools Customers table.
The results will help identify how first names can be separated
from full contact names.
******************************************************************************************************************
*/

-- Q: How to extract first name from ContactName?

-- A: Well, here is your problem...
-- ContactName = Maria Anders -> Maria

SELECT t.ContactName
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;