/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_lastname_s6_gw
PURPOSE: Compare the scalar function results with the original ad hoc query.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
The ad hoc query and user-defined function should return identical last names.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

SELECT t.ContactName
     , RIGHT(t.ContactName, CHARINDEX(' ', REVERSE(t.ContactName) + ' ') - 1) AS last_name_adhoc
     , dbo.udf_parse_last_name(t.ContactName) AS last_name_udf
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;
GO