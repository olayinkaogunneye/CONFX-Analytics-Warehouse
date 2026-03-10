# Slowly Changing Dimensions (SCD) – Documentation

This document explains the SCD1 and SCD2 implementations used in the **CONFX Analytics Warehouse**, including detection logic, stored procedures, and table structures.

---

## 1. Overview

The warehouse maintains customer master data using two change‑tracking strategies:

- **SCD1 (Type 1):** Overwrite changes, no history.
- **SCD2 (Type 2):** Preserve history by expiring old records and inserting new versions.

Both approaches use the Bronze customer table:

`DW18BronzeLH.dbo.em_customers`

as the source of truth.

---

## 2. SCD1 – Overwrite Strategy

### **Target Table**
`DW19_GreenWH.incremental.customers_scdtype1`

### **Behavior**
- New customers → inserted  
- Modified customers → overwritten  
- Deleted customers → removed  

### **Key Columns**
| Column | Description |
|--------|-------------|
| customer_surrogate_key | Sequential surrogate key |
| customer_id | Business key |
| customer_name | Current name |
| customer_email | Current email |
| modified | Last modified timestamp |

### **Pipeline Components**
- `p_scd1_bulk_insert_new_customer_records`
- `p_scd1_bulk_update_modified_customer_records`
- `p_scd1_bulk_delete_customer_records`
- `p_perform_scd1_customer_merge` (wrapper)

### **When to Use**
Use SCD1 when only the **latest state** matters and history is irrelevant (e.g., operational reporting).

---

## 3. SCD2 – Historical Tracking Strategy

### **Target Table**
`DW19_GreenWH.incremental.customers_scdtype2`

### **Behavior**
- New customers → inserted as new version  
- Modified customers → old version expired, new version inserted  
- Deleted customers → current version expired and marked deleted  

### **Key Columns**
| Column | Description |
|--------|-------------|
| customer_surrogate_key | Surrogate key for each version |
| customer_id | Business key |
| customer_name | Attribute |
| customer_email | Attribute |
| valid_from | When this version became active |
| valid_to | When this version expired (`9999-12-31` for current) |
| is_current | 1 = active version |
| is_deleted | 1 = logically deleted |

### **Pipeline Components**
- `p_scd2_bulk_insert_new_customer_records`
- `p_scd2_bulk_update_modified_customer_records`
- `p_scd2_bulk_delete_customer_records`
- `p_perform_scd2_customer_merge` (wrapper)

### **Versioning Logic**
1. **Insert new customer**  
   - Create a new row with `valid_from = modified`, `valid_to = 9999-12-31`, `is_current = 1`.

2. **Update existing customer**  
   - Expire old row (`valid_to = modified`, `is_current = 0`)  
   - Insert new row with updated attributes.

3. **Delete customer**  
   - Expire current row and set `is_deleted = 1`.

### **When to Use**
Use SCD2 when historical accuracy is required (e.g., customer evolution, regulatory reporting, trend analysis).

---

## 4. Merge Wrappers

### **SCD1 Wrapper**
`p_perform_scd1_customer_merge`

Runs insert → update → delete.

### **SCD2 Wrapper**
`p_perform_scd2_customer_merge`

Runs update → insert → delete in correct SCD2 order.

---

## 5. Summary

| Feature | SCD1 | SCD2 |
|--------|------|------|
| Keeps history | ❌ No | ✔️ Yes |
| Overwrites data | ✔️ Yes | ❌ No |
| Uses surrogate key | ✔️ Yes | ✔️ Yes (per version) |
| Tracks valid_from / valid_to | ❌ No | ✔️ Yes |
| Tracks is_current | ❌ No | ✔️ Yes |
| Tracks is_deleted | ❌ No | ✔️ Yes |

Both SCD strategies are implemented using clean, modular stored procedures and can be scheduled independently or orchestrated through Fabric/Synapse pipelines.

