-- ============================================================
-- DW022 – Attendance Logs Conformed
-- Unifies LV and STOCK attendance into a single conformed table
-- ============================================================

WITH lv_attendance AS (
    SELECT
        CONCAT('1_', value) AS master_session_id,
        amap.CRM_Customer_ID AS attendee_customer_id,
        NULL AS scan_timestamp
    FROM dbo.lv_attendance_records arec
    JOIN dbo.lv_attendees_mapping amap
        ON arec.attendee_id = amap.attendee_id
    CROSS APPLY STRING_SPLIT(arec.sessions_attended, ',')
),

stock_attendance AS (
    SELECT
        CONCAT('2_', session_id) AS master_session_id,
        crm_user_id AS attendee_customer_id,
        tap_timestamp AS scan_timestamp
    FROM dbo.stock_check_ins
),

attendance_altogether AS (
    SELECT master_session_id, attendee_customer_id, scan_timestamp
    FROM lv_attendance
    UNION ALL
    SELECT master_session_id, attendee_customer_id, scan_timestamp
    FROM stock_attendance
)

SELECT 
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS unique_attendance_log_id,
    master_session_id,
    attendee_customer_id,
    scan_timestamp
INTO dbo.lv_attendance_log_conformed
FROM attendance_altogether;
