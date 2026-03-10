# Notes and References – CONFX Analytics Warehouse

## 1. Design Decisions

### 1.1 Medallion Architecture
Chosen for:
- Clear separation of concerns  
- Scalability  
- Reproducibility  
- Industry alignment (Databricks, Fabric, Synapse)

### 1.2 SCD Strategy
- **SCD1** for operational reporting  
- **SCD2** for historical customer tracking  
- Surrogate keys generated in incremental layer  

### 1.3 Star Schema
- Supports BI tools (Power BI, Tableau)
- Enables fast aggregations
- Conformed dimensions ensure consistency

---

## 2. Naming Conventions
- `Dim*` for dimensions  
- `Fact*` for fact tables  
- `conformed_*` for Green Layer  
- `customers_scdtype1/2` for incremental pipelines  

---

## 3. Future Enhancements
- Real‑time ingestion  
- Additional conferences  
- Predictive analytics  
- Customer churn modeling  
- Speaker performance scoring  

---

## 4. References
- Microsoft Fabric documentation  
- Kimball Dimensional Modeling  
- Medallion Architecture best practices  
- SQL Server SCD patterns