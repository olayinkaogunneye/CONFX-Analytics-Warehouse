# Bronze Layer Schema Documentation

The Bronze layer contains raw, untransformed data loaded directly from CSV files into Fabric Lakehouse tables using Spark.  
Schemas were inferred automatically using `inferSchema=True`.  
This document provides a clear, reproducible description of each table.

---

## 1. `em_customers`
**Source file:** `CRMCustomers.csv`  
**Description:** Raw customer records from the CRM system.

| Column         | Type      | Description                          | Nullable |
|----------------|-----------|--------------------------------------|----------|
| customer_id    | INT       | Unique identifier for each customer  | No       |
| customer_name  | STRING    | Full name of the customer            | Yes      |
| customer_email | STRING    | Email address                        | Yes      |
| modified       | TIMESTAMP | Last modified timestamp from source  | Yes      |

**Sample rows:**
customer_id | customer_name  | customer_email             | modified
5002        | Henry McAll    | henrymac@example.com       | 2026-03-09 15:55:24
5003        | Bob Teler      | bobteler@example.com       | 2026-03-09 15:55:24


## 2. `conference_events`
**Source file:** `ConferenceEvents.csv`  
**Description:** Mapping table linking each conference to its assigned venue.

| Column        | Type | Description                            | Nullable |
|---------------|------|----------------------------------------|----------|
| conference_id | INT  | Unique identifier for each conference  | No       |
| conf_venue_id | INT  | Foreign key referencing the venue used | No       |

**Sample rows:**

| conference_id | conf_venue_id |
|---------------|----------------|
| 1             | 1              |
| 2             | 5              |

## 3. `em_venues`
**Source file:** `Venues.csv`  
**Description:** Raw venue information including location, capacity, and hire cost.

| Column         | Type     | Description                         | Nullable |
|----------------|----------|-------------------------------------|----------|
| venue_id       | INT      | Unique identifier for each venue    | No       |
| location       | STRING   | City or location of the venue       | No       |
| cost_to_hire   | INT      | Cost required to hire the venue     | No       |
| total_capacity | INT      | Maximum attendee capacity           | No       |
| deal_agreed    | BOOLEAN  | Indicates if a deal has been agreed | No       |

**Sample rows:**

| venue_id | location   | cost_to_hire | total_capacity | deal_agreed |
|----------|------------|--------------|----------------|-------------|
| 1        | LAS VEGAS  | 100000       | 3000           | True        |
| 5        | STOCKHOLM  | 140000       | 2000           | True        |


## 4. `lv_attendance_records`
**Source file:** `LVAttendanceRecords.csv`  
**Description:** Raw attendance data showing which sessions each attendee participated in. Sessions are stored as comma‑separated values.

| Column            | Type   | Description                                   | Nullable |
|-------------------|--------|-----------------------------------------------|----------|
| attendee_id       | INT    | Unique identifier for each attendee           | No       |
| sessions_attended | STRING | Comma-separated list of attended session IDs  | Yes      |

**Sample rows:**

| attendee_id | sessions_attended        |
|-------------|---------------------------|
| 1           | 34,10,71,77,32,84         |
| 8           | 90                        |
| 14          | 58,47,68,32,19,30,17      |


## 5. `lv_attendees_mapping`
**Source file:** `LVAttendees_mapping.csv`  
**Description:** Mapping between Live Venue (LV) attendee IDs and CRM customer IDs.

| Column          | Type | Description                          | Nullable |
|-----------------|------|--------------------------------------|----------|
| attendee_id     | INT  | Unique identifier for each attendee  | No       |
| CRM_Customer_ID | INT  | Corresponding CRM customer ID        | No       |

**Sample rows:**

| attendee_id | CRM_Customer_ID |
|-------------|------------------|
| 1           | 1154             |
| 2           | 193              |
| 3           | 1456             |

## 6. `lv_rooms`
**Source file:** `LVRooms.csv`  
**Description:** Raw room information for all rooms used during the conference.

| Column             | Type       | Description                          | Nullable |
|--------------------|------------|--------------------------------------|----------|
| room_id            | INT        | Unique identifier for each room      | No       |
| room_name          | STRING     | Name of the room                     | No       |
| room_capacity      | INT        | Maximum seating capacity             | No       |
| last_modified_date | TIMESTAMP  | Last modified timestamp from source  | Yes      |

**Sample rows:**

| room_id | room_name | room_capacity | last_modified_date   |
|---------|-----------|---------------|-----------------------|
| 1       | Room A    | 257           | 2024-03-01 09:00:00   |
| 3       | Room C    | 944           | 2024-03-01 09:00:00   |


## 7. `lv_schedule`
**Source file:** `LVSchedule.csv`  
**Description:** Raw session schedule including speakers, rooms, and timing.

| Column             | Type       | Description                          | Nullable |
|--------------------|------------|--------------------------------------|----------|
| session_id         | INT        | Unique identifier for each session   | No       |
| speaker_id         | INT        | Identifier of the speaker            | No       |
| room_id            | INT        | Identifier of the room               | No       |
| session_name       | STRING     | Name of the session                  | No       |
| session_date       | DATE       | Date of the session                  | No       |
| start_time         | STRING     | Start time of the session            | No       |
| end_time           | STRING     | End time of the session              | No       |
| last_modified_date | TIMESTAMP  | Last modified timestamp from source  | Yes      |

**Sample rows:**

| session_id | speaker_id | room_id | session_name                   | session_date |
|------------|------------|---------|--------------------------------|--------------|
| 0          | 49         | 3       | Data Engineering Automation    | 2024-03-29   |
| 1          | 44         | 2       | Modern Data Warehousing        | 2024-03-29   |

## 8. `lv_speakers`
**Source file:** `LVSpeakers.csv`  
**Description:** Raw list of speakers presenting at the conference.

| Column             | Type       | Description                          | Nullable |
|--------------------|------------|--------------------------------------|----------|
| speaker_id         | INT        | Unique identifier for each speaker   | No       |
| speaker_name       | STRING     | Full name of the speaker             | No       |
| speaker_bio        | STRING     | Short biography                      | Yes      |
| last_modified_date | TIMESTAMP  | Last modified timestamp from source  | Yes      |

**Sample rows:**

| speaker_id | speaker_name         | speaker_bio                     |
|------------|-----------------------|----------------------------------|
| 1          | Kathleen Ellis DDS    | Author of multiple books…        |
| 7          | Justin Stephenson     | Analytics expert…                |


## 9. `em_offers`
**Source file:** `Offers.csv`  
**Description:** Raw ticket offer information including pricing and validity periods for each conference.

| Column                  | Type     | Description                               | Nullable |
|-------------------------|----------|-------------------------------------------|----------|
| offer_id                | INT      | Unique identifier for each offer          | No       |
| offer_from_date         | DATE     | Start date of the offer                   | No       |
| offer_end_date          | DATE     | End date of the offer                     | No       |
| conference_id           | INT      | Identifier of the related conference      | No       |
| office_price_per_ticket | DECIMAL  | Price per ticket during the offer period  | No       |

**Sample rows:**

| offer_id | offer_from_date | offer_end_date | conference_id | office_price_per_ticket |
|----------|------------------|----------------|----------------|--------------------------|
| 0        | 2024-01-04       | 2024-02-27     | 1              | 1311.11                  |
| 7        | 2024-07-25       | 2024-08-28     | 2              | 1372.22                  |


## 10. `stock_sessions`
**Source file:** `STOCKSessions.csv`  
**Description:** Raw session metadata for the Stockholm conference, including speakers, stages, and timing.

| Column             | Type       | Description                          | Nullable |
|--------------------|------------|--------------------------------------|----------|
| session_id         | INT        | Unique identifier for each session   | No       |
| session_name       | STRING     | Name of the session                  | No       |
| speaker_id         | INT        | Identifier of the speaker            | No       |
| stage_name         | STRING     | Name of the stage                    | No       |
| session_length     | INT        | Duration of the session in minutes   | No       |
| session_start_time | STRING     | Start time of the session            | No       |
| session_date       | DATE       | Date of the session                  | No       |
| updated_timestamp  | TIMESTAMP  | Last modified timestamp from source  | Yes      |

**Sample rows:**

| session_id | session_name                               | speaker_id | stage_name | session_length |
|------------|---------------------------------------------|------------|------------|----------------|
| 1          | Real-Time Analytics with Microsoft Fabric   | 44         | Sydsteg    | 30             |
| 2          | Building Scalable Data Pipelines            | 12         | Nordsteg   | 45             |


## 11. `stock_check_ins`
**Source file:** `STOCKCheck_Ins.csv`  
**Description:** Raw check-in logs for attendees at Stockholm conference sessions.

| Column       | Type       | Description                          | Nullable |
|--------------|------------|--------------------------------------|----------|
| attendee_id  | INT        | Unique identifier for each attendee  | No       |
| session_id   | INT        | Identifier of the session attended   | No       |
| check_in_time| TIMESTAMP  | Timestamp of attendee check-in       | Yes      |

**Sample rows:**

| attendee_id | session_id | check_in_time        |
|-------------|------------|-----------------------|
| 1           | 34         | 2024-09-20 09:01:22   |
| 2           | 12         | 2024-09-20 10:15:47   |


## 12. `em_ticket_sales`
**Source file:** `TicketSales.csv`  
**Description:** Raw ticket purchase transactions recorded from the CRM system.

| Column            | Type   | Description                               | Nullable |
|-------------------|--------|-------------------------------------------|----------|
| CRM_Customer_ID   | INT    | Identifier of the customer who purchased  | No       |
| offer_id          | INT    | Identifier of the applied offer           | No       |
| tickets_purchased | INT    | Number of tickets purchased               | No       |
| OrderDate         | DATE   | Date the order was placed                 | No       |

**Sample rows:**

| CRM_Customer_ID | offer_id | tickets_purchased | OrderDate   |
|------------------|----------|-------------------|--------------|
| 1154             | 0        | 2                 | 2024-01-15   |
| 193              | 7        | 1                 | 2024-08-01   |
