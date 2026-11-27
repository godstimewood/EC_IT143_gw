USE EC_IT143_DA;
GO

DROP TABLE IF EXISTS dbo.t_soccer_players_by_position;
GO

CREATE TABLE dbo.t_soccer_players_by_position
(
    SoccerPositionID INT IDENTITY(1,1) PRIMARY KEY,
    Position VARCHAR(50) NOT NULL,
    NumberOfPlayers INT NOT NULL
);
GO