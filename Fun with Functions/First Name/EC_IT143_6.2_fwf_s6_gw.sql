/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s6_gw
PURPOSE: Compare the scalar function results with the original ad hoc query.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
The ad hoc query and user-defined function should return identical first names.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

SELECT t.ContactName
     , LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name_adhoc
     , dbo.udf_parse_first_name(t.ContactName) AS first_name_udf
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;
GO