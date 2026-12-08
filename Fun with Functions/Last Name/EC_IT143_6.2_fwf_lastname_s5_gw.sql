/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_lastname_s5_gw
PURPOSE: Create a user-defined scalar function to extract last names.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
The function accepts a combined name and returns the last name.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

CREATE FUNCTION dbo.udf_parse_last_name
(
    @v_combined_name AS VARCHAR(500)
)
RETURNS VARCHAR(100)
AS
BEGIN

    DECLARE @v_last_name AS VARCHAR(100);

    SET @v_last_name = RIGHT(@v_combined_name, CHARINDEX(' ', REVERSE(@v_combined_name) + ' ') - 1);

    RETURN @v_last_name;

END;
GO