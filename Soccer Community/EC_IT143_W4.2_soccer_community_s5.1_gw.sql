USE EC_IT143_DA;
GO

DROP TABLE IF EXISTS dbo.t_soccer_players_by_position;
GO

SELECT *
INTO dbo.t_soccer_players_by_position
FROM dbo.v_soccer_players_by_position;
GO

SELECT *
FROM dbo.t_soccer_players_by_position;
GO