USE EC_IT143_DA;
GO

DROP TABLE IF EXISTS dbo.t_consumer_transactions_by_category;
GO

SELECT *
INTO dbo.t_consumer_transactions_by_category
FROM dbo.v_consumer_transactions_by_category;
GO

SELECT *
FROM dbo.t_consumer_transactions_by_category;
GO