-- ============================================================
-- DW026 – SCD1 Detection Logic
-- Detects NEW, UPDATED, and DELETED customer records
-- Source: DW18BronzeLH.dbo.em_customers
-- Target: DW19_GreenWH.incremental.customers_scdtype1
-- ============================================================

---------------------------------------------------------------
-- 1. NEW CUSTOMER DETECTION
---------------------------------------------------------------

IF NOT EXISTS (
    SELECT 1 FROM sys.schemas WHERE name = 'incremental'
)
BEGIN
    EXEC('CREATE SCHEMA incremental');
END;

IF OBJECT_ID('DW19_GreenWH.incremental.customers_scdtype1') IS NULL
BEGIN
    CREATE TABLE DW19_GreenWH.incremental.customers_scdtype1
    (
        customer_surrogate_key INT NOT NULL,
        customer_id INT NOT NULL,
        customer_name VARCHAR(200) NULL,
        customer_email VARCHAR(200) NULL,
        modified DATETIME2(6) NULL
    );
END;

DROP TABLE IF EXISTS DW19_GreenWH.incremental.stg_scd1_new_customers;

SELECT
    src.customer_id,
    src.customer_name,
    src.customer_email,
    src.modified
INTO DW19_GreenWH.incremental.stg_scd1_new_customers
FROM DW18BronzeLH.dbo.em_customers AS src
LEFT JOIN DW19_GreenWH.incremental.customers_scdtype1 AS tgt
    ON src.customer_id = tgt.customer_id
WHERE tgt.customer_id IS NULL;


---------------------------------------------------------------
-- 2. UPDATED CUSTOMER DETECTION
---------------------------------------------------------------
DROP TABLE IF EXISTS DW19_GreenWH.incremental.stg_scd1_modified_customers;

SELECT
    src.customer_id,
    src.customer_name,
    src.customer_email,
    src.modified
INTO DW19_GreenWH.incremental.stg_scd1_modified_customers
FROM DW18BronzeLH.dbo.em_customers AS src
INNER JOIN DW19_GreenWH.incremental.customers_scdtype1 AS tgt
    ON src.customer_id = tgt.customer_id
WHERE 
       ISNULL(src.customer_name, '') <> ISNULL(tgt.customer_name, '')
    OR ISNULL(src.customer_email, '') <> ISNULL(tgt.customer_email, '')
    OR ISNULL(src.modified, '1900-01-01') <> ISNULL(tgt.modified, '1900-01-01');


---------------------------------------------------------------
-- 3. DELETED CUSTOMER DETECTION
---------------------------------------------------------------
DROP TABLE IF EXISTS DW19_GreenWH.incremental.stg_scd1_deleted_customers;

SELECT
    tgt.customer_id
INTO DW19_GreenWH.incremental.stg_scd1_deleted_customers
FROM DW19_GreenWH.incremental.customers_scdtype1 AS tgt
LEFT JOIN DW18BronzeLH.dbo.em_customers AS src
    ON tgt.customer_id = src.customer_id
WHERE src.customer_id IS NULL;