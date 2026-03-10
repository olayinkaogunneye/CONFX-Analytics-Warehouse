
---

# ⭐ 3. **erd.md** (Star Schema ERD)

```md
# Entity Relationship Diagram – Star Schema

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