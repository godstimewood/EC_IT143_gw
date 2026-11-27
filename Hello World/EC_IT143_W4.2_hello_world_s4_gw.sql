/*
    EC_IT143_W4.2_hello_world_s4_gw.sql

    Step 4: Turn the ad hoc SQL query into a view.

    Question:
    What is the current date and time?

    Purpose:
    Create a reusable SQL view that retrieves
    the current date and time.
*/

CREATE VIEW dbo.v_hello_world
AS
    SELECT GETDATE() AS CurrentDateTime;
GO