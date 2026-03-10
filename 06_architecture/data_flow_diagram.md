
---

# ⭐ 2. **data_flow_diagram.md**

```md
# Data Flow Diagram – CONFX Analytics Warehouse

```mermaid
sequenceDiagram
    autonumber

    participant SRC as Source Systems
    participant BRZ as Bronze Layer
    participant GRN as Green Layer
    participant INC as Incremental Pipelines
    participant TGT as Target Layer
    participant BI as Power BI / Analytics

    SRC->>BRZ: Ingest raw CSV / API / DB extracts
    BRZ->>GRN: Clean, standardize, conform datasets
    GRN->>INC: Run SCD1/SCD2 detection logic
    INC->>INC: Apply insert/update/delete procedures
    INC->>TGT: Populate DimCustomer (SCD2)
    GRN->>TGT: Populate DimSession, DimVenue, DimSpeaker
    GRN->>TGT: Populate FactAttendance, FactTicketSales
    TGT->>BI: Serve analytics-ready star schema