/* ============================================================
   DIMENSION TABLES – TARGET LAYER
   ============================================================ */

---------------------------------------------------------------
-- 1. DimCustomer (SCD2)
---------------------------------------------------------------
DROP TABLE IF EXISTS dbo.DimCustomer;

SELECT
    customer_surrogate_key AS customer_sk,
    customer_id,
    customer_name,
    customer_email,
    valid_from,
    valid_to,
    is_current,
    is_deleted
INTO dbo.DimCustomer
FROM DW19_GreenWH.incremental.customers_scdtype2;


---------------------------------------------------------------
-- 2. DimSession
---------------------------------------------------------------
DROP TABLE IF EXISTS dbo.DimSession;

SELECT
    ROW_NUMBER() OVER (ORDER BY master_session_id) AS session_sk,
    master_session_id,
    session_name,
    venue_sk,
    conference_id,
    master_speaker_id,
    stage_name,
    session_length,
    session_date,
    session_start_time
INTO dbo.DimSession
FROM dbo.conformed_sessions;


---------------------------------------------------------------
-- 3. DimDate
---------------------------------------------------------------
DROP TABLE IF EXISTS dbo.DimDate;

SELECT
    datekey AS date_sk,
    date,
    day,
    month,
    year
INTO dbo.DimDate
FROM dbo.dim_date;


---------------------------------------------------------------
-- 4. DimVenue
---------------------------------------------------------------
DROP TABLE IF EXISTS dbo.DimVenue;

SELECT
    ROW_NUMBER() OVER (ORDER BY venue_id) AS venue_sk,
    venue_id,
    venue_name,
    venue_city,
    venue_country,
    total_capacity,
    deal_agreed
INTO dbo.DimVenue
FROM dbo.em_venues;


---------------------------------------------------------------
-- 5. DimSpeaker
---------------------------------------------------------------
DROP TABLE IF EXISTS dbo.DimSpeaker;

SELECT
    ROW_NUMBER() OVER (ORDER BY master_speaker_id) AS speaker_sk,
    master_speaker_id,
    speaker_name
INTO dbo.DimSpeaker
FROM (
    SELECT DISTINCT master_speaker_id, speaker_name
    FROM dbo.conformed_sessions
) speakers;
