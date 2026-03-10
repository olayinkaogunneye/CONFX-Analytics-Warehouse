CREATE OR ALTER PROCEDURE incremental.p_scd1_bulk_delete_customer_records
AS
BEGIN

    DROP TABLE IF EXISTS #customers_deletescdtype1;

    -- Detect DELETED records
    SELECT
        tgt.customer_id
    INTO #customers_deletescdtype1
    FROM DW19_GreenWH.incremental.customers_scdtype1 AS tgt
    LEFT JOIN DW18BronzeLH.dbo.em_customers AS src
        ON tgt.customer_id = src.customer_id
    WHERE src.customer_id IS NULL;

    -- If no deleted records, exit
    IF NOT EXISTS (SELECT 1 FROM #customers_deletescdtype1)
        RETURN;

    -- Delete from target
    DELETE tgt
    FROM DW19_GreenWH.incremental.customers_scdtype1 AS tgt
    INNER JOIN #customers_deletescdtype1 AS del
        ON tgt.customer_id = del.customer_id;

    DROP TABLE IF EXISTS #customers_deletescdtype1;

END;
