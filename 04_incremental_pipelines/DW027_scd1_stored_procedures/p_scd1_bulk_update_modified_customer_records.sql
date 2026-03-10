CREATE OR ALTER PROCEDURE incremental.p_scd1_bulk_update_modified_customer_records
AS
BEGIN

    DROP TABLE IF EXISTS #customers_updatescdtype1;

    -- Detect UPDATED records
    SELECT
        src.customer_id,
        src.customer_name,
        src.customer_email,
        src.modified
    INTO #customers_updatescdtype1
    FROM DW18BronzeLH.dbo.em_customers AS src
    INNER JOIN DW19_GreenWH.incremental.customers_scdtype1 AS tgt
        ON src.customer_id = tgt.customer_id
    WHERE 
           ISNULL(src.customer_name, '') <> ISNULL(tgt.customer_name, '')
        OR ISNULL(src.customer_email, '') <> ISNULL(tgt.customer_email, '')
        OR ISNULL(src.modified, '1900-01-01') <> ISNULL(tgt.modified, '1900-01-01');

    -- If no modified records, exit
    IF NOT EXISTS (SELECT 1 FROM #customers_updatescdtype1)
        RETURN;

    -- Apply updates
    UPDATE tgt
    SET 
        tgt.customer_name = src.customer_name,
        tgt.customer_email = src.customer_email,
        tgt.modified = src.modified
    FROM DW19_GreenWH.incremental.customers_scdtype1 AS tgt
    INNER JOIN #customers_updatescdtype1 AS src
        ON src.customer_id = tgt.customer_id;

    DROP TABLE IF EXISTS #customers_updatescdtype1;

END;
