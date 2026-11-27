USE EC_IT143_DA;
GO

EXEC dbo.usp_load_consumer_transactions_by_category;
GO

SELECT *
FROM dbo.t_consumer_transactions_by_category;
GO