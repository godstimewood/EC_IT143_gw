/*
*****************************************************************************************************************
NAME:    EC_IT143_W6.3_Performance_Analysis_gw
PURPOSE: Analyze query performance and identify missing index recommendations.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.3.

RUNTIME:
To be determined.

NOTES:
This script uses execution plans to investigate query performance.
******************************************************************************************************************
*/

USE AdventureWorks2025;
GO

-- Query 1: Search for addresses in Bothell

SELECT *
FROM Person.Address AS pa
WHERE pa.City = 'Bothell';
GO

-- Step 2: Create the recommended missing index

-- Create index on Person.Address (City)

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_gw_Address_City'
      AND object_id = OBJECT_ID('Person.Address')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_gw_Address_City
    ON Person.Address (City);
END;
GO

-- Query 2: Search sales orders by purchase order number

USE AdventureWorks2025;
GO

SELECT
    soh.SalesOrderID,
    soh.OrderDate,
    soh.CustomerID,
    soh.PurchaseOrderNumber,
    soh.TotalDue
FROM Sales.SalesOrderHeader AS soh
WHERE soh.PurchaseOrderNumber = 'PO522145787';
GO

-- Step 3: Create the second recommended missing index

-- Create index on Sales.SalesOrderHeader (PurchaseOrderNumber)

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_gw_SalesOrderHeader_PurchaseOrderNumber'
      AND object_id = OBJECT_ID('Sales.SalesOrderHeader')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_gw_SalesOrderHeader_PurchaseOrderNumber
    ON Sales.SalesOrderHeader (PurchaseOrderNumber);
END;
GO