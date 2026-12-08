/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_lastmodifiedby_s4_gw
PURPOSE: Create an AFTER UPDATE trigger to record the last modified person.

MODIFICATION LOG:
Ver      Date        Author        Description
-----    ----------  ------------  -------------------------------------------------------------------------------
1.0      12/08/2026  gw            1. Created this script for EC_IT143 Assignment 6.2.

RUNTIME:
1s

NOTES:
SUSER_NAME() records the SQL Server login responsible for the update.
The trigger ignores updates that only modify audit columns.
******************************************************************************************************************
*/

USE EC_IT143_DA;
GO

CREATE TRIGGER dbo.trg_UpdateLastModifiedBy
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Ignore updates that only modify audit columns.
    IF NOT
    (
        UPDATE(CustomerName)
        OR UPDATE(ContactName)
        OR UPDATE(Address)
        OR UPDATE(City)
        OR UPDATE(Country)
    )
        RETURN;

    UPDATE t
    SET LastModifiedBy = SUSER_NAME()
    FROM dbo.t_w3_schools_customers AS t
    INNER JOIN inserted AS i
        ON t.CustomerID = i.CustomerID;
END;
GO