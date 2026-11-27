USE EC_IT143_DA;
GO

TRUNCATE TABLE dbo.t_soccer_players_by_position;
GO

INSERT INTO dbo.t_soccer_players_by_position
    (Position, NumberOfPlayers)
SELECT
    Position,
    NumberOfPlayers
FROM dbo.v_soccer_players_by_position;
GO

SELECT *
FROM dbo.t_soccer_players_by_position;
GO