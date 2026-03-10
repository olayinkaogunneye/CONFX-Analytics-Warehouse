CREATE OR ALTER PROCEDURE incremental.p_perform_scd1_customer_merge
AS
BEGIN
    PRINT 'Starting SCD1 Merge Process...';

    -- 1. Insert new customers
    PRINT 'Inserting NEW customer records...';
    EXEC incremental.p_scd1_bulk_insert_new_customer_records;

    -- 2. Update modified customers
    PRINT 'Updating MODIFIED customer records...';
    EXEC incremental.p_scd1_bulk_update_modified_customer_records;

    -- 3. Delete removed customers
    PRINT 'Deleting REMOVED customer records...';
    EXEC incremental.p_scd1_bulk_delete_customer_records;

    PRINT 'SCD1 Merge Process Completed Successfully.';
END;