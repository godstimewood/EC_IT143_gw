/*****************************************************************************************************************
NAME:    EC_IT143_W3.4_gw.sql
PURPOSE: To answer eight business and metadata questions using SQL queries on the AdventureWorks sample database.

MODIFICATION LOG:
Ver      Date        Author          Description
-----   ----------   -------------   -------------------------------------------------------------------------------
1.0     11/15/2026  Godstime Wozuame Created this script to answer eight AdventureWorks questions for EC IT143.
                                    Included business questions of marginal, moderate, and increased complexity,
                                    as well as metadata queries using INFORMATION_SCHEMA views.

RUNTIME:
Approximately 1-3 seconds per query, depending on system performance.

NOTES:
This script was developed as part of the EC IT143 W3.4 assignment.
It uses the AdventureWorks2025 database to answer questions submitted
by classmates and two original metadata questions.

The script demonstrates the use of SELECT statements, filtering,
sorting, aggregate functions, JOIN operations, GROUP BY, and
INFORMATION_SCHEMA views.

Sales totals are calculated using SalesOrderDetail.LineTotal,
which accounts for line discounts but excludes tax and freight.

Each question includes its original author's name, interpretation,
expected results, and estimated runtime.

******************************************************************************************************************/

USE AdventureWorks2025;
GO


/* ============================================================
   QUESTION 1 - BUSINESS USER: MARGINAL COMPLEXITY

   Original Author: BLESSING AMOS

   Question:
   Which products are currently listed in the Production.Product table?

   Interpretation:
   Retrieve products whose selling period has started and whose
   selling period has not ended.

   Expected Result:
   Product ID, product name, product number, list price,
   and selling dates.

   Estimated Runtime: Less than 1 second.
   ============================================================ */

SELECT
    ProductID,
    Name AS ProductName,
    ProductNumber,
    ListPrice,
    SellStartDate,
    SellEndDate
FROM Production.Product
WHERE SellStartDate <= GETDATE()
  AND (SellEndDate IS NULL OR SellEndDate >= GETDATE())
ORDER BY
    Name;
GO


/* ============================================================
   QUESTION 2 - BUSINESS USER: MARGINAL COMPLEXITY

   Original Author: John Allotey

   Question:
   What are the ten most expensive products based on their
   list prices?

   Interpretation:
   Retrieve the ten products with the highest list prices,
   arranged from highest to lowest.

   Expected Result:
   Ten products with their names, product numbers, and list prices.

   Estimated Runtime: Less than 1 second.
   ============================================================ */

SELECT TOP (10)
    ProductID,
    Name AS ProductName,
    ProductNumber,
    ListPrice
FROM Production.Product
ORDER BY
    ListPrice DESC,
    Name;
GO


/* ============================================================
   QUESTION 3 - BUSINESS USER: MODERATE COMPLEXITY

   Original Author: destin okoutonadja

   Question:
   Which five customers have placed the highest total number
   of sales orders, and what are their full names?

   Interpretation:
   Count the number of sales orders placed by each individual
   customer and retrieve the five customers with the highest
   order counts.

   Expected Result:
   Five customers with their full names and total order counts.

   Estimated Runtime: 1-2 seconds.
   ============================================================ */

SELECT TOP (5)
    c.CustomerID,
    CONCAT(p.FirstName, ' ', p.LastName) AS CustomerFullName,
    COUNT(soh.SalesOrderID) AS TotalOrders
FROM Sales.Customer AS c
INNER JOIN Person.Person AS p
    ON c.PersonID = p.BusinessEntityID
INNER JOIN Sales.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
GROUP BY
    c.CustomerID,
    p.FirstName,
    p.LastName
ORDER BY
    TotalOrders DESC,
    CustomerFullName;
GO


/* ============================================================
   QUESTION 4 - BUSINESS USER: MODERATE COMPLEXITY

   Original Author: Carlos Ruiz

   Question:
   Which customers placed the most orders, and how much did
   they spend in total?

   Interpretation:
   Count each customer's sales orders and calculate their
   total spending using sales order line totals.

   Both individual and store customers are included.

   Expected Result:
   Customer ID, customer name, number of orders, and total spending.

   Estimated Runtime: 1-3 seconds.
   ============================================================ */

SELECT
    c.CustomerID,
    COALESCE(
        NULLIF(CONCAT(p.FirstName, ' ', p.LastName), ' '),
        s.Name,
        'Customer ' + CONVERT(VARCHAR(20), c.CustomerID)
    ) AS CustomerName,
    COUNT(DISTINCT soh.SalesOrderID) AS TotalOrders,
    SUM(sod.LineTotal) AS TotalSpent
FROM Sales.Customer AS c
INNER JOIN Sales.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
LEFT JOIN Person.Person AS p
    ON c.PersonID = p.BusinessEntityID
LEFT JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID
GROUP BY
    c.CustomerID,
    p.FirstName,
    p.LastName,
    s.Name
ORDER BY
    TotalOrders DESC,
    TotalSpent DESC;
GO


/* ============================================================
   QUESTION 5 - BUSINESS USER: INCREASED COMPLEXITY

   Original Author: ALEXSANDER MACHAD

   Question:
   For online orders placed in 2013, what were the total units
   ordered and total sales after line discounts, before tax
   and freight, for each bicycle subcategory?

   Interpretation:
   Retrieve online orders placed during 2013, connect products
   to their subcategories, and calculate total quantities and
   sales for each bicycle subcategory.

   Expected Result:
   Bicycle subcategory, total units ordered, and total sales
   after line discounts.

   Estimated Runtime: 1-3 seconds.
   ============================================================ */

SELECT
    psc.ProductSubcategoryID,
    psc.Name AS BicycleSubcategory,
    SUM(sod.OrderQty) AS TotalUnitsOrdered,
    SUM(sod.LineTotal) AS TotalSalesAfterDiscount
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
INNER JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
INNER JOIN Production.ProductSubcategory AS psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
INNER JOIN Production.ProductCategory AS pc
    ON psc.ProductCategoryID = pc.ProductCategoryID
WHERE soh.OnlineOrderFlag = 1
  AND soh.OrderDate >= '20130101'
  AND soh.OrderDate < '20140101'
  AND pc.Name = 'Bikes'
GROUP BY
    psc.ProductSubcategoryID,
    psc.Name
ORDER BY
    TotalUnitsOrdered DESC,
    psc.Name;
GO


/* ============================================================
   QUESTION 6 - BUSINESS USER: INCREASED COMPLEXITY

   Original Author: Jose Valderrama Almanza

   Question:
   Who are the top ten customers based on total purchases?
   Show their names, number of orders, and total amount spent.

   Interpretation:
   Calculate each customer's total spending using sales order
   line totals, count their orders, and rank customers by
   total spending.

   Both individual and store customers are included.

   Expected Result:
   Top ten customers with their names, number of orders,
   and total amount spent.

   Estimated Runtime: 1-3 seconds.
   ============================================================ */

SELECT TOP (10)
    c.CustomerID,
    COALESCE(
        NULLIF(CONCAT(p.FirstName, ' ', p.LastName), ' '),
        s.Name,
        'Customer ' + CONVERT(VARCHAR(20), c.CustomerID)
    ) AS CustomerName,
    COUNT(DISTINCT soh.SalesOrderID) AS NumberOfOrders,
    SUM(sod.LineTotal) AS TotalAmountSpent
FROM Sales.Customer AS c
INNER JOIN Sales.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
LEFT JOIN Person.Person AS p
    ON c.PersonID = p.BusinessEntityID
LEFT JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID
GROUP BY
    c.CustomerID,
    p.FirstName,
    p.LastName,
    s.Name
ORDER BY
    TotalAmountSpent DESC,
    NumberOfOrders DESC;
GO


/* ============================================================
   QUESTION 7 - METADATA: INFORMATION_SCHEMA.COLUMNS

   Original Author: Godstime (My Own Question)

   Question:
   Can you list all the tables and their corresponding column
   names available in the Production schema using the
   INFORMATION_SCHEMA.COLUMNS view?

   Interpretation:
   Retrieve the names of all tables in the Production schema
   together with their column names, data types, column order,
   maximum character lengths, and NULL settings.

   Expected Result:
   A list of Production tables and their corresponding columns.

   Estimated Runtime: Less than 1 second.
   ============================================================ */

SELECT
    c.TABLE_SCHEMA,
    c.TABLE_NAME,
    c.ORDINAL_POSITION,
    c.COLUMN_NAME,
    c.DATA_TYPE,
    c.CHARACTER_MAXIMUM_LENGTH,
    c.IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS AS c
INNER JOIN INFORMATION_SCHEMA.TABLES AS t
    ON c.TABLE_SCHEMA = t.TABLE_SCHEMA
   AND c.TABLE_NAME = t.TABLE_NAME
WHERE c.TABLE_SCHEMA = 'Production'
  AND t.TABLE_TYPE = 'BASE TABLE'
ORDER BY
    c.TABLE_NAME,
    c.ORDINAL_POSITION;
GO


/* ============================================================
   QUESTION 8 - METADATA: INFORMATION_SCHEMA.VIEWS

   Original Author: Godstime (My Own Question)

   Question:
   Can you identify all the views available in the AdventureWorks
   database using the INFORMATION_SCHEMA.VIEWS view?

   Interpretation:
   Retrieve all views available in the current AdventureWorks
   database, including their schema names and check-option settings.

   Expected Result:
   A list of database views with their schema names and
   CHECK_OPTION values.

   Estimated Runtime: Less than 1 second.
   ============================================================ */

SELECT
    TABLE_SCHEMA AS ViewSchema,
    TABLE_NAME AS ViewName,
    CHECK_OPTION
FROM INFORMATION_SCHEMA.VIEWS
ORDER BY
    TABLE_SCHEMA,
    TABLE_NAME;
GO