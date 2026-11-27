USE EC_IT143_DA;
GO

SELECT
    COALESCE(pos.p_name, 'Unassigned') AS Position,
    COUNT(player.pl_id) AS NumberOfPlayers
FROM MyFC.dbo.tblPlayerDim AS player
LEFT JOIN MyFC.dbo.tblPositionDim AS pos
    ON player.p_id = pos.p_id
GROUP BY COALESCE(pos.p_name, 'Unassigned')
ORDER BY Position;
GO