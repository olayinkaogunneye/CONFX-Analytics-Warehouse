CREATE OR ALTER PROCEDURE incremental.p_scd1_customer_merge_optimized
AS
BEGIN

    PRINT 'Starting Optimized SCD1 MERGE...';

    MERGE DW19_GreenWH.incremental.customers_scdtype1 AS tgt
    USING DW18BronzeLH.dbo.em_customers AS src
        ON tgt.customer_id = src.customer_id

    -- 1. UPDATE existing customers
    WHEN MATCHED AND 
    (
           ISNULL(src.customer_name, '') <> ISNULL(tgt.customer_name, '')
        OR ISNULL(src.customer_email, '') <> ISNULL(tgt.customer_email, '')
        OR ISNULL(src.modified, '1900-01-01') <> ISNULL(tgt.modified, '1900-01-01')
    )
    THEN UPDATE SET
        tgt.customer_name = src.customer_name,
        tgt.customer_email = src.customer_email,
        tgt.modified = src.modified

    -- 2. INSERT new customers
    WHEN NOT MATCHED BY TARGET
    THEN INSERT
    (
        customer_surrogate_key,
        customer_id,
        customer_name,
        customer_email,
        modified
    )
    VALUES
    (
        (SELECT ISNULL(MAX(customer_surrogate_key), 0) + 
                ROW_NUMBER() OVER (ORDER BY (SELECT NULL))
         FROM DW19_GreenWH.incremental.customers_scdtype1),
        src.customer_id,
        src.customer_name,
        src.customer_email,
        src.modified
    )

    -- 3. DELETE removed customers
    WHEN NOT MATCHED BY SOURCE
    THEN DELETE;

    PRINT 'Optimized SCD1 MERGE Completed Successfully.';

END;