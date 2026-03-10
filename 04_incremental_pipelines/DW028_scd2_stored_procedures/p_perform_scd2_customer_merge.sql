CREATE OR ALTER PROCEDURE incremental.p_perform_scd2_customer_merge
AS
BEGIN
    PRINT 'Starting SCD2 Merge...';

    EXEC incremental.p_scd2_bulk_update_modified_customer_records;
    EXEC incremental.p_scd2_bulk_insert_new_customer_records;
    EXEC incremental.p_scd2_bulk_delete_customer_records;

    PRINT 'SCD2 Merge Completed Successfully.';
END;