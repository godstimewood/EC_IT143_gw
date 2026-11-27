USE EC_IT143_DA;
GO

EXEC dbo.usp_load_soccer_players_by_position;
GO

SELECT *
FROM dbo.t_soccer_players_by_position;
GO