/*
    EC_IT143_W4.2_hello_world_s5.2_gw.sql

    Step 5.2: Refine the table architecture.

    Purpose:
    Recreate the table with an appropriate
    primary key and data type.
*/

DROP TABLE IF EXISTS dbo.t_hello_world;
GO

CREATE TABLE dbo.t_hello_world
(
    HelloWorldID INT IDENTITY(1,1) PRIMARY KEY,
    CurrentDateTime DATETIME NOT NULL
);
GO