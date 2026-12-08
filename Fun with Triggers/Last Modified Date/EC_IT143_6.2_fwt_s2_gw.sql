/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s2_gw
PURPOSE: Begin answering the question about recording the last modified date and time.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
This script identifies the proposed solution using a SQL Server trigger.
******************************************************************************************************************
*/

-- Q: How to automatically record the last modified date and time
-- whenever a customer record is updated?

-- A: Well, here is your problem...
-- When a customer record is updated, SQL Server should automatically
-- record the date and time of that modification.