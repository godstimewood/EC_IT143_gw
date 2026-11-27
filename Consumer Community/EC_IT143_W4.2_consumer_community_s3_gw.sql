USE EC_IT143_DA;
GO

SELECT
    COALESCE(Category, 'Uncategorized') AS Category,
    SUM(Amount) AS TotalTransactionAmount
FROM Simpsons.dbo.Planet_Express
GROUP BY COALESCE(Category, 'Uncategorized')
ORDER BY Category;
GO