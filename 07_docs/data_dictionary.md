# Data Dictionary – CONFX Analytics Warehouse

This document lists all tables in the Target Layer and Incremental Pipelines, including column definitions and descriptions.

---

## 1. DimCustomer (SCD2)

| Column | Type | Description |
|--------|------|-------------|
| customer_sk | int | SCD2 surrogate key |
| customer_id | int | Business key |
| customer_name | varchar | Customer name |
| customer_email | varchar | Email |
| valid_from | datetime2 | Version start |
| valid_to | datetime2 | Version end |
| is_current | bit | 1 = active version |
| is_deleted | bit | 1 = logically deleted |

---

## 2. DimSession

| Column | Type | Description |
|--------|------|-------------|
| session_sk | int | Surrogate key |
| master_session_id | varchar | Conformed session ID |
| session_name | varchar | Name |
| conference_id | int | LV or STOCK |
| master_speaker_id | varchar | Conformed speaker ID |
| stage_name | varchar | Venue/stage |
| session_length | int | Duration in minutes |
| session_date | date | Date |
| session_start_time | time | Start time |

---

## 3. DimDate

| Column | Type | Description |
|--------|------|-------------|
| date_sk | int | Surrogate key |
| date | date | Actual date |
| day | int | Day of month |
| month | int | Month |
| year | int | Year |

---

## 4. DimVenue

| Column | Type | Description |
|--------|------|-------------|
| venue_sk | int | Surrogate key |
| venue_id | int | Business key |
| venue_name | varchar | Name |
| venue_city | varchar | City |
| venue_country | varchar | Country |

---

## 5. DimSpeaker

| Column | Type | Description |
|--------|------|-------------|
| speaker_sk | int | Surrogate key |
| master_speaker_id | varchar | Conformed speaker ID |
| speaker_name | varchar | Name |

---

## 6. FactTicketSales

| Column | Type | Description |
|--------|------|-------------|
| ticket_sales_sk | int | Surrogate key |
| customer_sk | int | FK → DimCustomer |
| order_date_sk | int | FK → DimDate |
| offer_id | int | Ticket offer |
| conference_id | int | LV or STOCK |
| tickets_purchased | int | Quantity |
| total_transaction_cost | decimal | Revenue |

---

## 7. FactAttendance

| Column | Type | Description |
|--------|------|-------------|
| attendance_sk | int | Surrogate key |
| customer_sk | int | FK → DimCustomer |
| session_sk | int | FK → DimSession |
| attendance_date_sk | int | FK → DimDate |
| scan_timestamp | datetime | Check‑in timestamp |