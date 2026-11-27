/*
    EC_IT143_W4.2_hello_world_s8_gw.sql

    Step 8: Execute the stored procedure.

    Purpose:
    Run the stored procedure that refreshes
    the t_hello_world table.
*/

EXEC dbo.usp_hello_world;
GO

-- Verify the results
SELECT *
FROM dbo.t_hello_world;
GO