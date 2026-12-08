/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s5_gw
PURPOSE: Test the trigger that records the last modified date and time.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
A temporary update is performed inside a transaction.
The transaction is rolled back to preserve the original customer data.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

-- Display the customer record before testing.
SELECT CustomerID, ContactName, LastModifiedDate
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO

-- Begin a transaction.
BEGIN TRANSACTION;

-- Temporarily update the customer record.
UPDATE dbo.t_w3_schools_customers
SET Address = Address + ' (TEST)'
WHERE CustomerID = 1;

-- Check whether the trigger recorded the modification date and time.
SELECT CustomerID, ContactName, Address, LastModifiedDate
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;

-- Roll back the test to preserve the original data.
ROLLBACK TRANSACTION;
GO

-- Confirm that the original customer data has been restored.
SELECT CustomerID, ContactName, Address, LastModifiedDate
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO