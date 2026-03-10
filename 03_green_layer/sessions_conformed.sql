-- ============================================================
-- DW019 – Sessions Conformed
-- Unifies LV and STOCK sessions into a single conformed table
-- ============================================================

WITH lv_sessions AS (
    SELECT 
        CONCAT('1_', sch.session_id) AS master_session_id,
        1 AS conference_id,
        sch.session_name,
        CONCAT('1_', sch.speaker_id) AS master_speaker_id,
        speak.speaker_name,
        room.room_name AS stage_name,
        DATEDIFF(MINUTE, sch.start_time, sch.end_time) AS session_length,
        sch.start_time AS session_start_time,
        sch.session_date,
        sch.last_modified_date
    FROM dbo.lv_schedule sch
    JOIN dbo.lv_speakers speak 
        ON sch.speaker_id = speak.speaker_id
    JOIN dbo.lv_rooms room 
        ON sch.room_id = room.room_id
),

stock_sessions AS (
    SELECT
        CONCAT('2_', session_id) AS master_session_id,
        2 AS conference_id,
        session_name,
        CONCAT('2_', speaker_id) AS master_speaker_id,
        NULL AS speaker_name,
        stage_name,
        session_length,
        session_start_time,
        session_date,
        updated_timestamp AS last_modified_date
    FROM dbo.stock_sessions
),

union_two AS (
    SELECT * FROM lv_sessions
    UNION ALL
    SELECT * FROM stock_sessions
)

SELECT *
INTO dbo.conformed_sessions
FROM union_two;
