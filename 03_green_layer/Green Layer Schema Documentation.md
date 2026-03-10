# Green Layer – Schema Documentation
The Green Layer contains **conformed**, **standardized**, and **analytics‑ready** tables created from the raw Bronze layer.  
These tables unify LV and Stockholm conference data, standardize IDs, and prepare the warehouse for SCD logic and star‑schema modeling.

---

## 1. `conformed_sessions`
**Source:** `DW019_sessions_conformed.sql`  
**Description:** Unified session metadata from LV and Stockholm conferences.  
LV sessions include speaker names and room names; Stockholm sessions include stage names and calculated end times.

| Column              | Type       | Description                                      | Nullable |
|---------------------|------------|--------------------------------------------------|----------|
| master_session_id   | STRING     | Conformed session ID (`1_x` or `2_x`)            | No       |
| conference_id       | INT        | Conference identifier (1 = LV, 2 = STOCK)        | No       |
| session_name        | STRING     | Name of the session                              | No       |
| master_speaker_id   | STRING     | Conformed speaker ID (`1_x` or `2_x`)            | No       |
| speaker_name        | STRING     | Speaker name (LV only)                           | Yes      |
| stage_name          | STRING     | Room or stage name                               | Yes      |
| session_length      | INT        | Duration of the session in minutes               | No       |
| session_start_time  | STRING     | Start time of the session                        | No       |
| session_date        | DATE       | Date of the session                              | No       |
| last_modified_date  | TIMESTAMP  | Last modified timestamp from source              | Yes      |

**Sample rows:**

| master_session_id | conference_id | session_name                    | master_speaker_id | speaker_name       | stage_name | session_length | session_start_time | session_date |
|-------------------|---------------|----------------------------------|--------------------|---------------------|------------|----------------|---------------------|--------------|
| 1_0               | 1             | Data Engineering Automation      | 1_49              | Kathleen Ellis DDS | Room C     | 45             | 09:00               | 2024‑03‑29   |
| 2_1               | 2             | Real‑Time Analytics w/ Fabric    | 2_44              | NULL                | Sydsteg    | 30             | 10:00               | 2024‑09‑20   |

---

## 2. `ticket_sales`
**Source:** `DW020_ticket_sales.sql`  
**Description:** Conformed ticket sales fact table combining customer purchases, offers, and conference metadata.

| Column                 | Type      | Description                                      | Nullable |
|------------------------|-----------|--------------------------------------------------|----------|
| em_customer_id         | INT       | Customer ID from CRM                             | No       |
| conference_id          | INT       | Conference associated with the offer             | No       |
| offer_id               | INT       | Offer applied to the purchase                    | No       |
| tickets_purchased      | INT       | Number of tickets purchased                      | No       |
| total_transaction_cost | DECIMAL   | Calculated revenue (tickets × price)             | No       |
| office_price_per_ticket| DECIMAL   | Price per ticket                                 | No       |
| order_date             | DATE      | Date of purchase                                 | No       |

**Sample rows:**

| em_customer_id | conference_id | offer_id | tickets_purchased | total_transaction_cost | office_price_per_ticket | order_date  |
|----------------|----------------|----------|-------------------|-------------------------|--------------------------|-------------|
| 1154           | 1              | 0        | 2                 | 2622.22                 | 1311.11                  | 2024‑01‑15  |
| 193            | 2              | 7        | 1                 | 1372.22                 | 1372.22                  | 2024‑08‑01  |

---

## 3. `dim_date`
**Source:** `DW021_date_dimension/p_generate_dim_date.sql`  
**Description:** Standard date dimension generated dynamically using a stored procedure.  
Includes basic calendar attributes used for reporting and time‑series analysis.

| Column   | Type | Description                     | Nullable |
|----------|------|---------------------------------|----------|
| date     | DATE | Actual date                     | No       |
| datekey  | INT  | YYYYMMDD integer key            | No       |
| day      | INT  | Day of month                    | No       |
| month    | INT  | Month number                    | No       |
| year     | INT  | Year number                     | No       |

**Sample rows:**

| date       | datekey   | day | month | year |
|------------|------------|-----|-------|------|
| 2024‑01‑01 | 20240101   | 1   | 1     | 2024 |
| 2024‑01‑02 | 20240102   | 2   | 1     | 2024 |

---

## 4. `lv_attendance_log_conformed`
**Source:** `DW022_attendance_logs_conformed.sql`  
**Description:** Unified attendance logs combining LV session attendance (string‑split) and Stockholm RFID check‑ins.

| Column                   | Type      | Description                                      | Nullable |
|--------------------------|-----------|--------------------------------------------------|----------|
| unique_attendance_log_id | INT       | Surrogate key                                    | No       |
| master_session_id        | STRING    | Conformed session ID (`1_x` or `2_x`)            | No       |
| attendee_customer_id     | INT       | Customer ID mapped from attendee ID              | No       |
| scan_timestamp           | TIMESTAMP | Check‑in timestamp (Stock only)                  | Yes      |

**Sample rows:**

| unique_attendance_log_id | master_session_id | attendee_customer_id | scan_timestamp        |
|---------------------------|-------------------|-----------------------|------------------------|
| 1                         | 1_34              | 1154                  | NULL                   |
| 2                         | 2_12              | 193                   | 2024‑09‑20 10:15:47    |

---

# Summary
The Green Layer provides:

- **Conformed sessions** across LV and Stockholm  
- **Unified ticket sales** with revenue calculations  
- **A reusable date dimension**  
- **A unified attendance log** ready for fact table modeling  

These tables form the foundation for the **Target Layer (Star Schema)** and the **Incremental Pipelines (SCD1/SCD2)**.