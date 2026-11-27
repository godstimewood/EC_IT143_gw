USE EC_IT143_DA;
GO

CREATE OR ALTER PROCEDURE dbo.usp_load_consumer_transactions_by_category
AS
BEGIN
    SET NOCOUNT ON;

    TRUNCATE TABLE dbo.t_consumer_transactions_by_category;

    INSERT INTO dbo.t_consumer_transactions_by_category
        (Category, TotalTransactionAmount)
    SELECT
        Category,
        TotalTransactionAmount
    FROM dbo.v_consumer_transactions_by_category;
END;
GO