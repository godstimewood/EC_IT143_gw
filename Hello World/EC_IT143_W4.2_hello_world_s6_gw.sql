/*
    EC_IT143_W4.2_hello_world_s6_gw.sql

    Step 6: Load the table from the view.

    Purpose:
    Clear existing records and insert fresh
    data from the v_hello_world view.
*/

TRUNCATE TABLE dbo.t_hello_world;
GO

INSERT INTO dbo.t_hello_world
(
    CurrentDateTime
)
SELECT
    CurrentDateTime
FROM dbo.v_hello_world;
GO

-- Verify the inserted data
SELECT *
FROM dbo.t_hello_world;
GO