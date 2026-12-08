/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_lastmodifiedby_s2_gw
PURPOSE: Begin answering the question about recording the last modified person.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
This script identifies the proposed solution using the SQL Server
SUSER_NAME() function and an AFTER UPDATE trigger.
******************************************************************************************************************
*/

-- Q: How to automatically record the person or SQL Server login
-- that last modified a customer record?

-- A: Well, here is your problem...
-- When a customer record is updated, SQL Server should automatically
-- record the login name responsible for the modification.