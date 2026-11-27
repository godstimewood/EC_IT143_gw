USE EC_IT143_DA;
GO

CREATE OR ALTER VIEW dbo.v_consumer_transactions_by_category
AS
    SELECT
        COALESCE(Category, 'Uncategorized') AS Category,
        SUM(Amount) AS TotalTransactionAmount
    FROM Simpsons.dbo.Planet_Express
    GROUP BY COALESCE(Category, 'Uncategorized');
GO

SELECT *
FROM dbo.v_consumer_transactions_by_category;
GO