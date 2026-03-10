# CONFX Analytics Warehouse – Full Project Report

## 1. Executive Summary
The CONFX Analytics Warehouse is a complete end‑to‑end data platform designed to unify conference data from multiple sources (Las Vegas, Stockholm, ticketing systems, attendance logs, and customer records).  
It follows a modern **Medallion Architecture** (Bronze → Green → Target) with **Incremental Pipelines (SCD1 + SCD2)** and a fully conformed **Star Schema** for analytics.

This warehouse supports:
- Customer lifecycle analytics  
- Ticket sales and revenue reporting  
- Session attendance and engagement insights  
- Operational conference performance metrics  

---

## 2. Architecture Overview

### 2.1 Medallion Layers
| Layer | Purpose |
|-------|---------|
| **Bronze** | Raw ingestion of all source data |
| **Green** | Cleaned, standardized, conformed datasets |
| **Incremental Pipelines** | SCD1 + SCD2 change tracking |
| **Target Layer** | Star schema for BI and analytics |

### 2.2 Architecture Diagram
See: `06_architecture/architecture_diagram.png`

---

## 3. Bronze Layer (Raw Ingestion)

### 3.1 Source Systems
- CSV files (customers, sessions, attendance, ticket sales)
- External APIs (optional future expansion)
- Operational databases

### 3.2 Bronze Tables
- `em_customers`
- `lv_sessions`
- `stockholm_sessions`
- `lv_attendance_log`
- `ticket_sales`

Bronze tables preserve raw structure and naming.

---

## 4. Green Layer (Conformed)

### 4.1 Purpose
The Green Layer unifies and standardizes data across conferences.

### 4.2 Key Conformed Tables
- `conformed_sessions`
- `lv_attendance_log_conformed`
- `ticket_sales_conformed`
- `dim_date`

### 4.3 Conformance Examples
- Unified session IDs (`master_session_id`)
- Unified speaker IDs (`master_speaker_id`)
- Standardized timestamps
- Consistent naming conventions

---

## 5. Incremental Pipelines (SCD1 + SCD2)

### 5.1 SCD1 – Overwrite Strategy
- No history
- Latest values only
- Used for operational reporting

Procedures:
- `p_scd1_bulk_insert_new_customer_records`
- `p_scd1_bulk_update_modified_customer_records`
- `p_scd1_bulk_delete_customer_records`
- `p_perform_scd1_customer_merge`

### 5.2 SCD2 – Historical Tracking
- Full version history
- `valid_from` / `valid_to`
- `is_current` and `is_deleted`

Procedures:
- `p_scd2_bulk_insert_new_customer_records`
- `p_scd2_bulk_update_modified_customer_records`
- `p_scd2_bulk_delete_customer_records`
- `p_perform_scd2_customer_merge`

---

## 6. Target Layer (Star Schema)

### 6.1 Dimensions
- **DimCustomer (SCD2)**
- **DimSession**
- **DimDate**
- **DimVenue**
- **DimSpeaker**

### 6.2 Facts
- **FactTicketSales**
- **FactAttendance**

### 6.3 Star Schema Diagram
See: `06_architecture/erd.png`

---

## 7. Business Value

The warehouse enables:
- Customer segmentation and retention analysis  
- Revenue forecasting  
- Session popularity and engagement insights  
- Operational conference performance reporting  
- Executive dashboards in Power BI  

---

## 8. Future Enhancements
- Real‑time ingestion  
- Additional conferences  
- Predictive analytics (attendance forecasting)  
- Speaker performance scoring  
- Customer churn modeling  

---

## 9. Conclusion
The CONFX Analytics Warehouse is a robust, scalable, and analytics‑ready platform that demonstrates modern data engineering best practices, including medallion architecture, SCD pipelines, and dimensional modeling.