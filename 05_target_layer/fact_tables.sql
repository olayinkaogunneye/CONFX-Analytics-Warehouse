/* ============================================================
   FACT TABLES – TARGET LAYER
   ============================================================ */

---------------------------------------------------------------
-- 1. FactTicketSales
---------------------------------------------------------------
DROP TABLE IF EXISTS dbo.FactTicketSales;

SELECT
    ROW_NUMBER() OVER (ORDER BY ts.em_customer_id, ts.order_date) AS ticket_sales_sk,
    dc.customer_sk,
    dd.date_sk AS order_date_sk,
    ts.offer_id,
    ts.conference_id,
    ts.tickets_purchased,
    ts.total_transaction_cost
INTO dbo.FactTicketSales
FROM dbo.ticket_sales ts
LEFT JOIN dbo.DimCustomer dc
    ON ts.em_customer_id = dc.customer_id
   AND dc.is_current = 1
LEFT JOIN dbo.DimDate dd
    ON ts.order_date = dd.date;


---------------------------------------------------------------
-- 2. FactAttendance
---------------------------------------------------------------
DROP TABLE IF EXISTS dbo.FactAttendance;

SELECT
    ROW_NUMBER() OVER (ORDER BY al.master_session_id, al.attendee_customer_id) AS attendance_sk,
    dc.customer_sk,
    ds.session_sk,
    dd.date_sk AS attendance_date_sk,
    al.scan_timestamp
INTO dbo.FactAttendance
FROM dbo.lv_attendance_log_conformed al
LEFT JOIN dbo.DimCustomer dc
    ON al.attendee_customer_id = dc.customer_id
   AND dc.is_current = 1
LEFT JOIN dbo.DimSession ds
    ON al.master_session_id = ds.master_session_id
LEFT JOIN dbo.DimDate dd
    ON CAST(al.scan_timestamp AS DATE) = dd.date;
