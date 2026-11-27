USE EC_IT143_DA;
GO

CREATE OR ALTER PROCEDURE dbo.usp_load_soccer_players_by_position
AS
BEGIN
    SET NOCOUNT ON;

    TRUNCATE TABLE dbo.t_soccer_players_by_position;

    INSERT INTO dbo.t_soccer_players_by_position
        (Position, NumberOfPlayers)
    SELECT
        Position,
        NumberOfPlayers
    FROM dbo.v_soccer_players_by_position;
END;
GO