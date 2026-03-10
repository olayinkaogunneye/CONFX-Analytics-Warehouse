CREATE OR ALTER PROCEDURE incremental.p_scd2_bulk_delete_customer_records
AS
BEGIN

    DROP TABLE IF EXISTS #customers_deletescdtype2;

    SELECT
        target.customer_id
    INTO #customers_deletescdtype2
    FROM DW19_GreenWH.incremental.customers_scdtype2 AS target
    LEFT JOIN DW18BronzeLH.dbo.em_customers AS source
        ON target.customer_id = source.customer_id
    WHERE source.customer_id IS NULL
      AND target.is_current = 1;

    IF NOT EXISTS (SELECT 1 FROM #customers_deletescdtype2)
        RETURN;

    UPDATE target
    SET 
        target.valid_to = SYSDATETIME(),
        target.is_current = 0,
        target.is_deleted = 1
    FROM DW19_GreenWH.incremental.customers_scdtype2 AS target
    INNER JOIN #customers_deletescdtype2 AS src
        ON src.customer_id = target.customer_id
    WHERE target.is_current = 1;

    DROP TABLE IF EXISTS #customers_deletescdtype2;

END;