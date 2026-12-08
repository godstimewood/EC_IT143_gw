/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s5_gw
PURPOSE: Create a user-defined scalar function to extract first names.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
Adapted from:
https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name

The function accepts a combined name and returns the first name.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

CREATE FUNCTION dbo.udf_parse_first_name
(
    @v_combined_name AS VARCHAR(500)
)
RETURNS VARCHAR(100)
AS
BEGIN

    DECLARE @v_first_name AS VARCHAR(100);

    SET @v_first_name = LEFT(@v_combined_name, CHARINDEX(' ', @v_combined_name + ' ') - 1);

    RETURN @v_first_name;

END;
GO