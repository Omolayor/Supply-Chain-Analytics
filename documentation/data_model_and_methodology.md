# Data model and methodology

## Model

There are two fact tables, each at a different grain, and both share the product, warehouse and date dimensions:

* `Fact_Orders`: one order line.
* `Inventory_Snapshots`: one product × warehouse × month.

All nine relationships are one-to-many and single-direction.

```mermaid
erDiagram
    Fact_Orders }o--|| Dim_Date : "OrderDate → Date"
    Fact_Orders }o--|| Dim_Product : ProductID
    Fact_Orders }o--|| Dim_Customer : CustomerID
    Fact_Orders }o--|| Dim_Channel : Channel
    Fact_Orders }o--|| Dim_Supplier : SupplierID
    Fact_Orders }o--|| Dim_Warehouse : WarehouseID
    Inventory_Snapshots }o--|| Dim_Date : "SnapshotMonth → Date"
    Inventory_Snapshots }o--|| Dim_Product : ProductID
    Inventory_Snapshots }o--|| Dim_Warehouse : WarehouseID
```

**Supporting tables:**

| Table | Type | Purpose |
|---|---|---|
| `Dim_Date` | DAX `CALENDAR` | 1 Jan 2024 – 31 Dec 2025, with Year, Quarter, Month, Year-Month, Week, Month Start |
| `Calculated Measures` | Measure table | 222 measures |
| `Parameter`, `Parameter 2`, `Parameter 6` | Field parameters | Metric-switch buttons on the Overview, Risks and Inventory pages |
| `Operational Issues`, `Financial Bridge`, `Inventory Flow`, `Waterfall Steps` | DAX `DATATABLE` | Category axes for the waterfall and issue breakdowns |

## Data preparation (Power Query)

* **Loading:** each sheet is loaded from the workbook, its headers are promoted and the columns are typed explicitly.
* **`Dim_Channel`:** the source sheet repeats the channel for every order, so Power Query de-duplicates it (`Table.Distinct`), leaving 4 channels, and adds an index.
* **Business rules:** derived statuses are DAX calculated columns:
  * `Delivery Status`, `OTIF Status` and `Order Risk Status`;
  * `Inventory Risk Flag`, `Inventory Coverage Band`, `Expiry Risk Status` and `Stock Movement Status`;
  * `Supplier Risk Tier`, `Warehouse Type` and others.

  This keeps every rule visible and auditable in the model.

## Core metrics

| Metric | Definition |
|---|---|
| Revenue / Gross Profit | `SUM(Revenue)`; Revenue − COGS |
| OTIF % | Average of the order-level `OTIF_Flag` |
| Late Delivery Rate | Orders with `LateDays > 0` ÷ all orders |
| Stockout Rate | Orders with `StockoutFlag = 1` ÷ all orders |
| Revenue at Risk | Revenue on orders with `StockoutFlag = 1` |
| MoM change (KPI cards) | Current month vs the previous month, e.g. `Revenue MoM % = (Revenue − Revenue PM) ÷ Revenue PM` |
| Inventory Risk Rate | Share of snapshots where opening stock ≤ reorder point |
| Expiry Risk Rate | Share of snapshots with any expired quantity |
| Slow Moving Inventory Rate | Closing stock in snapshots with < 300 units shipped ÷ all closing stock |
| Reorder Risk Products | Distinct products with opening stock ≤ reorder point |
| Inventory Coverage Band | Opening stock ÷ shipped qty × 30 days: Critical ≤ 7, Low ≤ 15, Healthy ≤ 30, Excess > 30 |

## Composite decision indices (author-defined)

The **Intelligence** page combines operational measures into weighted indices. The weights are the author's analytical choices, not industry standards:

| Index | Formula |
|---|---|
| **Portfolio Stability Index** | 100 − (Return Rate·100·0.30 + Waste Impact %·100·0.25 + Stockout Rate·100·0.25 + Avg Late Days·5·0.20) |
| **Supply Chain Resilience** | 100 − (Revenue at Risk/Revenue·100·0.40 + Stockout Rate·100·0.30 + Avg Late Days·5·0.30) |
| **Customer Burden Score** | Return Rate·100·0.30 + Avg Late Days·0.25 + Revenue at Risk/Revenue·100·0.25 + Stockout Rate·100·0.20 |
| **Strategic Risk Score** | Revenue at Risk share·0.35 + Return Rate·0.20 + Waste Impact·0.20 + Avg Late Days·5·0.15 + Stockout Rate·0.10 (rates in %) |
| **Risk Adjusted Profit** | Gross Profit − Defect Loss − Waste Cost − Return Impact − Late Delivery Impact − Revenue at Risk |
| **Profit Erosion %** | (Gross Profit − Risk Adjusted Profit) ÷ Gross Profit |

**How the cost components of Risk Adjusted Profit are estimated:**

| Component | Estimate |
|---|---|
| Defect Loss | Revenue × the suppliers' average defect rate |
| Waste Cost | Revenue × waste impact % |
| Return Impact | Revenue × return rate |
| Late Delivery Impact | Revenue × average late days ÷ 10 |

These are modelling proxies used to rank and compare portfolios. They are not accounting figures.
