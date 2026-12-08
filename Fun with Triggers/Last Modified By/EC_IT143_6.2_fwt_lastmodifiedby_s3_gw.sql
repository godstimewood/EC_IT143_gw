/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_lastmodifiedby_s3_gw
PURPOSE: Research and test a solution for recording the last modified person.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
SUSER_NAME() returns the current SQL Server login name.
LastModifiedBy will store the login responsible for modifying a customer record.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

-- Test the SQL Server login function.
SELECT SUSER_NAME() AS CurrentSQLServerLogin;
GO

-- Add the LastModifiedBy column if it does not already exist.
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedBy SYSNAME;
END;
GO

-- Confirm that the column exists.
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 't_w3_schools_customers'
  AND COLUMN_NAME = 'LastModifiedBy';
GO