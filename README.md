# CONFX Analytics Warehouse  
A Modern Medallion‑Architecture Data Platform for Conference Analytics

## 📌 Overview
The **CONFX Analytics Warehouse** is a complete end‑to‑end data engineering project built using a modern **Medallion Architecture** (Bronze → Green → Target) with fully implemented **Incremental Pipelines (SCD1 + SCD2)** and a conformed **Star Schema** for analytics.

It unifies data from multiple conferences (Las Vegas, Stockholm), ticketing systems, attendance logs, and customer records to deliver a scalable, analytics‑ready data platform.

This repository contains:
- Raw → curated data transformations  
- Conformed Green Layer datasets  
- Incremental SCD1 & SCD2 pipelines  
- Star schema fact & dimension tables  
- Architecture diagrams  
- Full project documentation  

---

## 🏗 Architecture Summary
```
### Medallion Layers
| Layer | Purpose |
|-------|---------|
| **Bronze** | Raw ingestion of all source data |
| **Green** | Cleaned, standardized, conformed datasets |
| **Incremental Pipelines** | SCD1 + SCD2 change tracking |
| **Target Layer** | Star schema for BI and analytics |

### Incremental Pipelines
- **SCD1**: Overwrite strategy (no history)  
- **SCD2**: Historical tracking with `valid_from`, `valid_to`, `is_current`, `is_deleted`  

### Target Layer (Star Schema)
- **Dimensions**: Customer (SCD2), Session, Date, Venue, Speaker  
- **Facts**: Ticket Sales, Attendance  
```
---

## 📂 Repository Structure

CONFX-Analytics-Warehouse/
│
├── 01_source_data/                     # Raw CSVs / extracts
│
├── 02_bronze_layer/                    # Raw ingestion tables
│
├── 03_green_layer/                     # Conformed datasets
│
├── 04_incremental_pipelines/
│   ├── DW026_scd1_detection_logic.sql
│   ├── DW027_scd1_stored_procedures/
│   ├── DW028_scd2_stored_procedures/
│   └── scd_documentation.md
│
├── 05_target_layer/
│   ├── star_schema_design.md
│   ├── fact_tables.sql
│   └── dimension_tables.sql
│
├── 06_architecture/
│   ├── architecture_diagram.png
│   ├── data_flow_diagram.png
│   └── erd.png
│
└── 07_docs/
├── CONFX_full_project_report.md
├── data_dictionary.md
└── notes_and_references.md

``

## ⭐ Key Features

### 🔹 1. Modern Medallion Architecture
A clean separation of raw, curated, and analytics‑ready data ensures scalability, reproducibility, and clarity.

### 🔹 2. Conformed Green Layer
Unifies sessions, speakers, attendance logs, and ticket sales across conferences.

### 🔹 3. Incremental Pipelines (SCD1 + SCD2)
- **SCD1**: Overwrite changes  
- **SCD2**: Full historical tracking  
- Includes detection logic + stored procedures for insert/update/delete  

### 🔹 4. Star Schema for Analytics
Optimized for BI tools like Power BI, Tableau, and Looker.

### 🔹 5. Full Documentation & Diagrams
- Architecture diagram  
- Data flow diagram  
- ERD  
- Data dictionary  
- Full project report  

---

## 📊 Business Value

This warehouse enables:
- Customer lifecycle analytics  
- Ticket sales & revenue reporting  
- Session attendance insights  
- Speaker & venue performance  
- Operational conference KPIs  
- Executive dashboards  

---

## 🚀 How to Use This Repository

1. Load Bronze tables from `01_source_data/`  
2. Run Green Layer transformations  
3. Execute SCD1/SCD2 incremental pipelines  
4. Build Target Layer fact & dimension tables  
5. Connect Power BI or any BI tool to the Target Layer  

---

## 📘 Documentation

All documentation is located in:

## 07_docs/ – Project Documentation


Including:
- Full project report  
- Data dictionary  
- Notes & references  

---

## 🧭 Future Enhancements

- Real‑time ingestion  
- Additional conferences  
- Predictive analytics (attendance forecasting)  
- Customer churn modeling  
- Speaker performance scoring  

---

## 🏁 Final Notes

This project demonstrates:
- Strong data engineering fundamentals  
- Clean SQL development  
- Incremental pipeline design  
- Dimensional modeling expertise  
- Professional documentation and architecture  

It is fully portfolio‑ready and suitable for interviews, case studies, and technical showcases.
