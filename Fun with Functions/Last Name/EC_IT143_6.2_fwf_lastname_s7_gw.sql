/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_lastname_s7_gw
PURPOSE: Test the scalar function against the ad hoc query using a CTE.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
The expected result is zero rows because both methods should return identical last names.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

WITH cte_last_name_test AS
(
    SELECT t.ContactName
         , RIGHT(t.ContactName, CHARINDEX(' ', REVERSE(t.ContactName) + ' ') - 1) AS last_name_adhoc
         , dbo.udf_parse_last_name(t.ContactName) AS last_name_udf
    FROM dbo.t_w3_schools_customers AS t
)
SELECT *
FROM cte_last_name_test
WHERE last_name_adhoc <> last_name_udf
   OR last_name_adhoc IS NULL
   OR last_name_udf IS NULL;
GO