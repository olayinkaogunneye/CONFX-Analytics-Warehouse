CREATE OR ALTER PROCEDURE incremental.p_scd1_bulk_insert_new_customer_records
AS
BEGIN

    DROP TABLE IF EXISTS #customers_scdtype1;

    -- Detect NEW records
    SELECT
        src.customer_id,
        src.customer_name,
        src.customer_email,
        src.modified
    INTO #customers_scdtype1
    FROM DW18BronzeLH.dbo.em_customers AS src
    LEFT JOIN DW19_GreenWH.incremental.customers_scdtype1 AS tgt
        ON src.customer_id = tgt.customer_id
    WHERE tgt.customer_id IS NULL;

    -- If no new records, exit
    IF NOT EXISTS (SELECT 1 FROM #customers_scdtype1)
        RETURN;

    DECLARE @MaxID BIGINT;

    SELECT @MaxID = ISNULL(MAX(customer_surrogate_key), 0)
    FROM DW19_GreenWH.incremental.customers_scdtype1;

    -- Insert new records
    INSERT INTO DW19_GreenWH.incremental.customers_scdtype1
    (
        customer_surrogate_key,
        customer_id,
        customer_name,
        customer_email,
        modified
    )
    SELECT
        @MaxID + ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS customer_surrogate_key,
        src.customer_id,
        src.customer_name,
        src.customer_email,
        src.modified
    FROM #customers_scdtype1 AS src;

    DROP TABLE IF EXISTS #customers_scdtype1;

END;
