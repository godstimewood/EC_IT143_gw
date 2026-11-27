/*
    EC_IT143_W4.2_hello_world_s5.1_gw.sql

    Step 5.1: Turn the view into a table.

    Purpose:
    Create a physical table using the results
    returned by the v_hello_world view.
*/

SELECT *
INTO dbo.t_hello_world
FROM dbo.v_hello_world;
GO