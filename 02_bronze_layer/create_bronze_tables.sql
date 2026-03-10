-- ============================================================
--  BRONZE LAYER – RAW TABLE CREATION
--  All tables mirror the exact structure of the source CSVs.
-- ============================================================

-- 1. em_customers
CREATE OR ALTER TABLE dbo.em_customers (
    customer_id INT NOT NULL,
    customer_name STRING,
    customer_email STRING,
    modified TIMESTAMP
);

-- 2. conference_events
CREATE OR ALTER TABLE dbo.conference_events (
    conference_id INT NOT NULL,
    conf_venue_id INT NOT NULL
);

-- 3. em_venues
CREATE OR ALTER TABLE dbo.em_venues (
    venue_id INT NOT NULL,
    location STRING NOT NULL,
    cost_to_hire INT NOT NULL,
    total_capacity INT NOT NULL,
    deal_agreed BOOLEAN NOT NULL
);

-- 4. lv_attendance_records
CREATE OR ALTER TABLE dbo.lv_attendance_records (
    attendee_id INT NOT NULL,
    sessions_attended STRING
);

-- 5. lv_attendees_mapping
CREATE OR ALTER TABLE dbo.lv_attendees_mapping (
    attendee_id INT NOT NULL,
    CRM_Customer_ID INT NOT NULL
);

-- 6. lv_rooms
CREATE OR ALTER TABLE dbo.lv_rooms (
    room_id INT NOT NULL,
    room_name STRING NOT NULL,
    room_capacity INT NOT NULL,
    last_modified_date TIMESTAMP
);

-- 7. lv_schedule
CREATE OR ALTER TABLE dbo.lv_schedule (
    session_id INT NOT NULL,
    speaker_id INT NOT NULL,
    room_id INT NOT NULL,
    session_name STRING NOT NULL,
    session_date DATE NOT NULL,
    start_time STRING NOT NULL,
    end_time STRING NOT NULL,
    last_modified_date TIMESTAMP
);

-- 8. lv_speakers
CREATE OR ALTER TABLE dbo.lv_speakers (
    speaker_id INT NOT NULL,
    speaker_name STRING NOT NULL,
    speaker_bio STRING,
    last_modified_date TIMESTAMP
);

-- 9. em_offers
CREATE OR ALTER TABLE dbo.em_offers (
    offer_id INT NOT NULL,
    offer_from_date DATE NOT NULL,
    offer_end_date DATE NOT NULL,
    conference_id INT NOT NULL,
    office_price_per_ticket DECIMAL(10,2) NOT NULL
);

-- 10. stock_sessions
CREATE OR ALTER TABLE dbo.stock_sessions (
    session_id INT NOT NULL,
    session_name STRING NOT NULL,
    speaker_id INT NOT NULL,
    stage_name STRING NOT NULL,
    session_length INT NOT NULL,
    session_start_time STRING NOT NULL,
    session_date DATE NOT NULL,
    updated_timestamp TIMESTAMP
);

-- 11. stock_check_ins
CREATE OR ALTER TABLE dbo.stock_check_ins (
    attendee_id INT NOT NULL,
    session_id INT NOT NULL,
    check_in_time TIMESTAMP
);

-- 12. em_ticket_sales
CREATE OR ALTER TABLE dbo.em_ticket_sales (
    CRM_Customer_ID INT NOT NULL,
    offer_id INT NOT NULL,
    tickets_purchased INT NOT NULL,
    OrderDate DATE NOT NULL
);
