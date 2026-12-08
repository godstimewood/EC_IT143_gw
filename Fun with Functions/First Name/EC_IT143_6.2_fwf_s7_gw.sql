/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s7_gw
PURPOSE: Test the scalar function against the ad hoc query using a CTE.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
The expected result is zero rows because both methods should return identical first names.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

WITH cte_first_name_test AS
(
    SELECT t.ContactName
         , LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name_adhoc
         , dbo.udf_parse_first_name(t.ContactName) AS first_name_udf
    FROM dbo.t_w3_schools_customers AS t
)
SELECT *
FROM cte_first_name_test
WHERE first_name_adhoc <> first_name_udf
   OR first_name_adhoc IS NULL
   OR first_name_udf IS NULL;
GO