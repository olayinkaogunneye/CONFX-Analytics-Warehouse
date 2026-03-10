-- ============================================================
--  BRONZE LAYER – VALIDATION QUERIES
-- ============================================================

-------------------------
-- 1. Row Count Checks
-------------------------
SELECT 'em_customers' AS table_name, COUNT(*) AS row_count FROM dbo.em_customers;
SELECT 'conference_events', COUNT(*) FROM dbo.conference_events;
SELECT 'em_venues', COUNT(*) FROM dbo.em_venues;
SELECT 'lv_attendance_records', COUNT(*) FROM dbo.lv_attendance_records;
SELECT 'lv_attendees_mapping', COUNT(*) FROM dbo.lv_attendees_mapping;
SELECT 'lv_rooms', COUNT(*) FROM dbo.lv_rooms;
SELECT 'lv_schedule', COUNT(*) FROM dbo.lv_schedule;
SELECT 'lv_speakers', COUNT(*) FROM dbo.lv_speakers;
SELECT 'em_offers', COUNT(*) FROM dbo.em_offers;
SELECT 'stock_sessions', COUNT(*) FROM dbo.stock_sessions;
SELECT 'stock_check_ins', COUNT(*) FROM dbo.stock_check_ins;
SELECT 'em_ticket_sales', COUNT(*) FROM dbo.em_ticket_sales;

-------------------------
-- 2. Null Checks on Key Columns
-------------------------
SELECT * FROM dbo.em_customers WHERE customer_id IS NULL;
SELECT * FROM dbo.conference_events WHERE conference_id IS NULL OR conf_venue_id IS NULL;
SELECT * FROM dbo.em_venues WHERE venue_id IS NULL;
SELECT * FROM dbo.lv_attendance_records WHERE attendee_id IS NULL;
SELECT * FROM dbo.lv_attendees_mapping WHERE attendee_id IS NULL OR CRM_Customer_ID IS NULL;
SELECT * FROM dbo.lv_rooms WHERE room_id IS NULL;
SELECT * FROM dbo.lv_schedule WHERE session_id IS NULL;
SELECT * FROM dbo.lv_speakers WHERE speaker_id IS NULL;
SELECT * FROM dbo.em_offers WHERE offer_id IS NULL;
SELECT * FROM dbo.stock_sessions WHERE session_id IS NULL;
SELECT * FROM dbo.stock_check_ins WHERE attendee_id IS NULL OR session_id IS NULL;
SELECT * FROM dbo.em_ticket_sales WHERE CRM_Customer_ID IS NULL;

-------------------------
-- 3. Duplicate Checks
-------------------------
SELECT customer_id, COUNT(*) FROM dbo.em_customers GROUP BY customer_id HAVING COUNT(*) > 1;
SELECT conference_id, COUNT(*) FROM dbo.conference_events GROUP BY conference_id HAVING COUNT(*) > 1;
SELECT venue_id, COUNT(*) FROM dbo.em_venues GROUP BY venue_id HAVING COUNT(*) > 1;
SELECT attendee_id, COUNT(*) FROM dbo.lv_attendance_records GROUP BY attendee_id HAVING COUNT(*) > 1;
SELECT attendee_id, COUNT(*) FROM dbo.lv_attendees_mapping GROUP BY attendee_id HAVING COUNT(*) > 1;
SELECT room_id, COUNT(*) FROM dbo.lv_rooms GROUP BY room_id HAVING COUNT(*) > 1;
SELECT session_id, COUNT(*) FROM dbo.lv_schedule GROUP BY session_id HAVING COUNT(*) > 1;
SELECT speaker_id, COUNT(*) FROM dbo.lv_speakers GROUP BY speaker_id HAVING COUNT(*) > 1;
SELECT offer_id, COUNT(*) FROM dbo.em_offers GROUP BY offer_id HAVING COUNT(*) > 1;
SELECT session_id, COUNT(*) FROM dbo.stock_sessions GROUP BY session_id HAVING COUNT(*) > 1;
SELECT attendee_id, session_id, COUNT(*) FROM dbo.stock_check_ins GROUP BY attendee_id, session_id HAVING COUNT(*) > 1;
SELECT CRM_Customer_ID, offer_id, COUNT(*) FROM dbo.em_ticket_sales GROUP BY CRM_Customer_ID, offer_id HAVING COUNT(*) > 1;
