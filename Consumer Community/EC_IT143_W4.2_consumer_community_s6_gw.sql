USE EC_IT143_DA;
GO

TRUNCATE TABLE dbo.t_consumer_transactions_by_category;
GO

INSERT INTO dbo.t_consumer_transactions_by_category
    (Category, TotalTransactionAmount)
SELECT
    Category,
    TotalTransactionAmount
FROM dbo.v_consumer_transactions_by_category;
GO

SELECT *
FROM dbo.t_consumer_transactions_by_category;
GO