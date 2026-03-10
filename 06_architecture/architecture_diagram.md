# Architecture Diagram – CONFX Analytics Warehouse

```mermaid
flowchart LR

    subgraph Source["01 – Source Systems"]
        A1["CSV Files"]
        A2["API / External Data"]
        A3["Operational DBs"]
    end

    subgraph Bronze["02 – Bronze Layer (Raw)"]
        B1["em_customers"]
        B2["lv_sessions"]
        B3["stockholm_sessions"]
        B4["ticket_sales"]
        B5["attendance_logs"]
    end

    subgraph Green["03 – Green Layer (Conformed)"]
        G1["conformed_sessions"]
        G2["conformed_attendance"]
        G3["conformed_ticket_sales"]
        G4["dim_date"]
    end

    subgraph Incremental["04 – Incremental Pipelines"]
        I1["SCD1 Detection + Procedures"]
        I2["SCD2 Detection + Procedures"]
        I3["customers_scdtype1"]
        I4["customers_scdtype2"]
    end

    subgraph Target["05 – Target Layer (Star Schema)"]
        D1["DimCustomer (SCD2)"]
        D2["DimSession"]
        D3["DimDate"]
        D4["DimVenue"]
        D5["DimSpeaker"]
        F1["FactTicketSales"]
        F2["FactAttendance"]
    end

    A1 --> B1
    A1 --> B4
    A1 --> B5
    A2 --> B2
    A3 --> B3

    B1 --> G1
    B2 --> G1
    B3 --> G1
    B4 --> G3
    B5 --> G2

    G1 --> I1
    G1 --> I2
    G2 --> I1
    G2 --> I2
    G3 --> I1
    G3 --> I2

    I4 --> D1
    G1 --> D2
    G4 --> D3
    B1 --> D4
    G1 --> D5

    D1 --> F1
    D3 --> F1

    D1 --> F2
    D2 --> F2
    D3 --> F2