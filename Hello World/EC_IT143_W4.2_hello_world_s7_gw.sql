/*
    EC_IT143_W4.2_hello_world_s7_gw.sql

    Step 7: Create a stored procedure.

    Purpose:
    Automate the process of loading the
    t_hello_world table from v_hello_world.
*/

CREATE OR ALTER PROCEDURE dbo.usp_hello_world
AS
BEGIN

    SET NOCOUNT ON;

    TRUNCATE TABLE dbo.t_hello_world;

    INSERT INTO dbo.t_hello_world
    (
        CurrentDateTime
    )
    SELECT
        CurrentDateTime
    FROM dbo.v_hello_world;

END;
GO