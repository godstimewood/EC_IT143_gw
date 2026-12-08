/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s3_gw
PURPOSE: Research and test a solution for recording the last modified date and time.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
GETDATE() returns the current SQL Server date and time.
LastModifiedDate will store the date and time a customer record is updated.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

-- Test the SQL Server date and time function.
SELECT GETDATE() AS CurrentDateTime;
GO

-- Add the LastModifiedDate column if it does not already exist.
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedDate') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedDate DATETIME;
END;
GO

-- Confirm that the column exists.
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 't_w3_schools_customers'
  AND COLUMN_NAME = 'LastModifiedDate';
GO