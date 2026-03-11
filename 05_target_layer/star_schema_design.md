# Target Layer – Star Schema Design (CONFX Analytics Warehouse)

The Target Layer provides a dimensional model optimized for analytics, BI dashboards, and reporting.  
It is built from the Green Layer conformed tables and the Incremental Pipeline SCD2 customer dimension.

This document defines the star schema, including fact tables, dimension tables, surrogate key strategy, and relationships.

---

# 1. Dimensional Modeling Overview

The CONFX conference analytics warehouse supports three major analytical themes:

1. **Ticket Sales & Revenue**
2. **Session Attendance & Engagement**
3. **Conference Operations (sessions, venues, speakers)**

To support these themes, the warehouse uses a **star schema** with:

- **Two core fact tables**
- **Five conformed dimensions**
- **SCD2 for DimCustomer**

---

# 2. Dimension Tables

## 2.1 DimCustomer (SCD2)
**Source:** `incremental.customers_scdtype2`  
**Grain:** One row per customer version (historical tracking)

| Column | Description |
|--------|-------------|
| customer_sk | Surrogate key (PK) |
| customer_id | Business key |
| customer_name | Customer name |
| customer_email | Email |
| valid_from | Version start |
| valid_to | Version end |
| is_current | 1 = active |
| is_deleted | 1 = logically deleted |

---

## 2.2 DimSession
**Source:** `dbo.conformed_sessions`  
**Grain:** One row per session

| Column | Description |
|--------|-------------|
| session_sk | Surrogate key |
| master_session_id | Conformed session ID |
| session_name | Name |
| venue_sk |Surrogate Key|
| conference_id | LV or STOCK |
| master_speaker_id | Conformed speaker ID |
| stage_name | Room / stage |
| session_length | Minutes |
| session_date | Date |
| session_start_time | Start time |

---

## 2.3 DimDate
**Source:** `dbo.dim_date`  
**Grain:** One row per calendar date

| Column | Description |
|--------|-------------|
| date_sk | Surrogate key |
| date | Actual date |
| day | Day of month |
| month | Month |
| year | Year |

---

## 2.4 DimVenue
**Source:** `dbo.em_venues`  
**Grain:** One row per venue

| Column | Description |
|--------|-------------|
| venue_sk | Surrogate key |
| venue_id | Business key |
| venue_name | Name |
| venue_city | City |
| venue_country | Country |
| total_capacity | Capacity|
| deal_agreed | true/false

---

## 2.5 DimSpeaker
**Source:** `dbo.lv_speakers` + Stockholm speakers (if available)  
**Grain:** One row per speaker

| Column | Description |
|--------|-------------|
| speaker_sk | Surrogate key |
| master_speaker_id | Conformed speaker ID |
| speaker_name | Name |
| speaker_bio | Optional |

---

# 3. Fact Tables

## 3.1 FactTicketSales
**Source:** `dbo.ticket_sales`  
**Grain:** One row per ticket purchase transaction

| Column | Description |
|--------|-------------|
| ticket_sales_sk | Surrogate key |
| customer_sk | FK → DimCustomer |
| offer_id | Offer purchased |
| conference_id | LV or STOCK |
| tickets_purchased | Quantity |
| total_transaction_cost | Revenue |
| order_date_sk | FK → DimDate |

---

## 3.2 FactAttendance
**Source:** `dbo.lv_attendance_log_conformed`  
**Grain:** One row per attendee per session

| Column | Description |
|--------|-------------|
| attendance_sk | Surrogate key |
| customer_sk | FK → DimCustomer |
| session_sk | FK → DimSession |
| scan_timestamp | Check‑in timestamp |
| attendance_date_sk | FK → DimDate |

---

# 4. Star Schema Diagram (Mermaid ERD)

```mermaid
erDiagram

    DimCustomer ||--o{ FactTicketSales : "customer_sk"
    DimCustomer ||--o{ FactAttendance : "customer_sk"

    DimSession ||--o{ FactAttendance : "session_sk"

    DimDate ||--o{ FactTicketSales : "order_date_sk"
    DimDate ||--o{ FactAttendance : "attendance_date_sk"

    DimVenue ||--o{ DimSession : "venue_sk"
    DimSpeaker ||--o{ DimSession : "speaker_sk"

    DimCustomer {
        int customer_sk PK
        int customer_id
        string customer_name
        string customer_email
        datetime valid_from
        datetime valid_to
        bit is_current
        bit is_deleted
    }

    DimSession {
        int session_sk PK
        string master_session_id
        string session_name
        int venue_sk
        int conference_id
        string master_speaker_id
        string stage_name
        int session_length
        date session_date
        time session_start_time
    }

    DimDate {
        int date_sk PK
        date date
        int day
        int month
        int year
    }

    DimVenue {
        int venue_sk PK
        int venue_id
        string venue_name
        string venue_city
        string venue_country
        int total_capacity
        bool deal_agreed
    }

    DimSpeaker {
        int speaker_sk PK
        string master_speaker_id
        string speaker_name
    }

    FactTicketSales {
        int ticket_sales_sk PK
        int customer_sk FK
        int order_date_sk FK
        int offer_id
        int conference_id
        int tickets_purchased
        decimal total_transaction_cost
    }

    FactAttendance {
        int attendance_sk PK
        int customer_sk FK
        int session_sk FK
        int attendance_date_sk FK
        datetime scan_timestamp
    }
```

# 5. Surrogate Key Strategy

| Table        | Surrogate Key        | Notes                                   |
|--------------|-----------------------|------------------------------------------|
| DimCustomer  | SCD2 surrogate key    | Generated in incremental layer           |
| DimSession   | session_sk            | Identity or hash of master_session_id    |
| DimDate      | date_sk               | Already generated                        |
| DimVenue     | venue_sk              | Identity                                 |
| DimSpeaker   | speaker_sk            | Identity                                 |
| Fact tables  | fact_sk               | Identity                                 |


# 6. Summary

The Target Layer provides:

A clean, conformed dimensional model

SCD2 customer history

Unified sessions across LV + Stockholm

Attendance and ticket sales facts

Fully BI‑ready structure

## This star schema supports:

Revenue analytics

Attendance heatmaps

Session popularity

Customer lifecycle analysis

Conference performance KPIs
