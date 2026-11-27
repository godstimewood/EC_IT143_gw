USE EC_IT143_DA;
GO

DROP TABLE IF EXISTS dbo.t_consumer_transactions_by_category;
GO

CREATE TABLE dbo.t_consumer_transactions_by_category
(
    TransactionCategoryID INT IDENTITY(1,1) PRIMARY KEY,
    Category VARCHAR(100) NOT NULL,
    TotalTransactionAmount FLOAT NULL
);
GO