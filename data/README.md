# Data

The report uses the **Food & Beverage Supply Chain** dataset supplied for the **ZoomCharts 4U Reports Challenge, May 2026** (`Dataset_food_beverage_supply_chain_4u_reports_challenge.xlsx`).

**The dataset is not included in this repository.** The challenge brief does not grant a licence to redistribute it.

## Workbook contents (checked from the original file)

| Sheet | Rows | Grain |
|---|---|---|
| `Fact_Orders` | 2,200 | One order line (unique `OrderID`), 2 Jan 2024 – 31 Dec 2025 |
| `Inventory_Snapshots` | 5,040 | One product × warehouse × month, Jan 2024 – Dec 2025 |
| `Dim_Product` | 42 | Product |
| `Dim_Customer` | 80 | Customer |
| `Dim_Supplier` | 8 | Supplier, with coordinates |
| `Dim_Warehouse` | 5 | Warehouse |
| `Dim_Channel` | 2,200 | One row per order, with only 4 distinct channels. Power Query de-duplicates it. |
| `Dim_Date` | 731 | Calendar for 2024–2025. The model uses its own DAX calendar instead. |
| `Data_Dictionary`, `PowerBI_Measures` | — | Notes supplied with the challenge |

**Quality checks I ran on the original workbook:**
* No missing values.
* No duplicate order IDs.
* Every `ProductID`, `CustomerID`, `WarehouseID`, `SupplierID` and `Channel` in `Fact_Orders` exists in its dimension table, so there are zero orphan keys.

Columns are described in [`../documentation/data_dictionary.md`](../documentation/data_dictionary.md). All figures in this repository describe this challenge dataset, not a real company.
