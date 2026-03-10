CREATE OR ALTER PROCEDURE incremental.p_scd2_bulk_insert_new_customer_records
AS
BEGIN

    DROP TABLE IF EXISTS #customers_insertscdtype2;

    SELECT
        source.customer_id,
        source.customer_name,
        source.customer_email,
        source.modified
    INTO #customers_insertscdtype2
    FROM DW18BronzeLH.dbo.em_customers AS source
    LEFT JOIN DW19_GreenWH.incremental.customers_scdtype2 AS target
        ON source.customer_id = target.customer_id
        AND target.is_current = 1
    WHERE target.customer_id IS NULL;

    IF NOT EXISTS (SELECT 1 FROM #customers_insertscdtype2)
        RETURN;

    DECLARE @MaxCustomerID INT;

    SELECT @MaxCustomerID = ISNULL(MAX(customer_surrogate_key), 0)
    FROM DW19_GreenWH.incremental.customers_scdtype2;

    INSERT INTO DW19_GreenWH.incremental.customers_scdtype2
    (
        customer_surrogate_key,
        customer_id,
        customer_name,
        customer_email,
        valid_from,
        valid_to,
        is_current,
        is_deleted
    )
    SELECT
    @MaxCustomerID + ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS [customer_surrogate_key],
    [stg].[customer_id],
    [stg].[customer_name],
    [stg].[customer_email],
    [valid_from] = [stg].[modified],
    [valid_to] = '9999-12-31 23:59:59',
    [is_current] = 1,
    [is_deleted] = 0
FROM #customers_insertscdtype2 [stg]

DROP TABLE IF EXISTS #customers_insertscdtype2;

END;