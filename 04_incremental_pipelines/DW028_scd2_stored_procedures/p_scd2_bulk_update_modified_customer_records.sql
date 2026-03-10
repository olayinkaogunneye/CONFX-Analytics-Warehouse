CREATE OR ALTER PROCEDURE incremental.p_scd2_bulk_update_modified_customer_records
AS
BEGIN

    DROP TABLE IF EXISTS #customers_updatescdtype2;

    SELECT
        source.customer_id,
        source.customer_name,
        source.customer_email,
        source.modified
    INTO #customers_updatescdtype2
    FROM DW18BronzeLH.dbo.em_customers AS source
    INNER JOIN DW19_GreenWH.incremental.customers_scdtype2 AS target
        ON target.customer_id = source.customer_id
       AND target.is_current = 1
    WHERE target.customer_name <> source.customer_name
       OR target.customer_email <> source.customer_email;

    IF NOT EXISTS (SELECT 1 FROM #customers_updatescdtype2)
        RETURN;

    -- expire old versions
    UPDATE target
    SET 
        target.valid_to = stg.modified,
        target.is_current = 0
    FROM DW19_GreenWH.incremental.customers_scdtype2 AS target
    INNER JOIN #customers_updatescdtype2 AS stg
        ON target.customer_id = stg.customer_id
    WHERE target.is_current = 1;

    DECLARE @MaxCustomerID INT;

    SELECT @MaxCustomerID = ISNULL(MAX(customer_surrogate_key), 0)
    FROM DW19_GreenWH.incremental.customers_scdtype2;

    -- insert new versions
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
FROM #customers_updatescdtype2 [stg]

DROP TABLE IF EXISTS #customers_updatescdtype2;

END;