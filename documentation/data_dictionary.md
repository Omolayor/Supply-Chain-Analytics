# Data dictionary

This dictionary was generated from the Power BI model.
* Columns marked *(calc)* are DAX calculated columns; their full definitions are in [`../dax/calculated_columns_and_tables.dax`](../dax/calculated_columns_and_tables.dax).
* The other columns are loaded from the challenge workbook through Power Query.

## Dim_Channel

| Column | Type | Notes |
|---|---|---|
| Channel | string |  |
| Index | int64 |  |

## Dim_Customer

| Column | Type | Notes |
|---|---|---|
| CustomerID | string |  |
| CustomerName | string |  |
| CustomerSegment | string |  |
| Country | string |  |
| City | string |  |
| SalesRegion | string |  |
| Priority | string |  |

## Dim_Product

| Column | Type | Notes |
|---|---|---|
| ProductID | string |  |
| Category | string |  |
| Subcategory | string |  |
| Brand | string |  |
| ProductName | string |  |
| ShelfLifeDays | int64 |  |
| StorageType | string |  |
| UnitWeightKg | double |  |
| ListPrice | double |  |
| StandardCost | double |  |
| Shelf Life Band | string | *(calc)* SWITCH( TRUE(), Dim_Product[ShelfLifeDays] <= 7, "Ultra Short", Dim_Product[ShelfLifeDays] <= 30, "Short", Dim |
| Storage Type | string | *(calc)* SWITCH( TRUE(), Dim_Product[Category] = "Frozen", "Cold Storage", Dim_Product[Category] = "Dairy", "Temperatur |
| Product Risk Category | string | *(calc)* SWITCH( TRUE(), Dim_Product[Category] IN {"Frozen","Bakery"}, "High Risk", Dim_Product[Category] IN {"Dairy"," |

## Fact_Orders

| Column | Type | Notes |
|---|---|---|
| OrderID | string |  |
| OrderDate | dateTime |  |
| RequiredDate | dateTime |  |
| ShipDate | dateTime |  |
| ProductID | string |  |
| CustomerID | string |  |
| Channel | string |  |
| SupplierID | string |  |
| WarehouseID | string |  |
| OrderQty | int64 |  |
| UnitPrice | double |  |
| DiscountPct | double |  |
| Revenue | double |  |
| UnitCost | double |  |
| COGS | double |  |
| GrossProfit | double |  |
| OTIF_Flag | int64 |  |
| LateDays | int64 |  |
| StockoutFlag | int64 |  |
| ReturnQty | int64 |  |
| WasteQty | int64 |  |
| QualityIssueFlag | int64 |  |
| PromoFlag | int64 |  |
| Delay Days | int64 | *(calc)* DATEDIFF( Fact_Orders[RequiredDate], Fact_Orders[ShipDate], DAY ) |
| Delivery Status | string | *(calc)* IF( Fact_Orders[Delay Days] > 0, "Late", "On Time" ) |
| Delay Bucket | string | *(calc)* SWITCH( TRUE(), Fact_Orders[Delay Days] <= 0, "On Time", Fact_Orders[Delay Days] <= 2, "1-2 Days", Fact_Orders |
| OTIF Status | string | *(calc)* IF( Fact_Orders[OTIF_Flag] = 1, "OTIF Met", "OTIF Failed" ) |
| Order Risk Status | string | *(calc)* SWITCH( TRUE(), Fact_Orders[StockoutFlag] = 1 && Fact_Orders[LateDays] > 5, "Critical", Fact_Orders[LateDays]  |
| Return Status | string | *(calc)* IF( Fact_Orders[ReturnQty] > 0, "Returned", "No Return" ) |
| Quality Status | string | *(calc)* IF( Fact_Orders[QualityIssueFlag] = 1, "Quality Issue", "No Issue" ) |
| Waste Status | string | *(calc)* SWITCH( TRUE(), Fact_Orders[WasteQty] >= 100, "Critical Waste", Fact_Orders[WasteQty] >= 50, "High Waste", Fac |
| Profitability Band | string | *(calc)* VAR Margin = DIVIDE( Fact_Orders[Revenue] - Fact_Orders[COGS], Fact_Orders[Revenue] ) RETURN SWITCH( TRUE(), M |
| Order Value Band | string | *(calc)* SWITCH( TRUE(), Fact_Orders[Revenue] >= 5000, "Enterprise", Fact_Orders[Revenue] >= 2000, "Large", Fact_Orders |
| Operational Failure Type | string | *(calc)* SWITCH( TRUE(), Fact_Orders[LateDays] > 0 && Fact_Orders[StockoutFlag] = 1, "Delivery + Stockout", Fact_Orders |

## Inventory_Snapshots

| Column | Type | Notes |
|---|---|---|
| SnapshotMonth | dateTime |  |
| ProductID | string |  |
| WarehouseID | string |  |
| OpeningStock | int64 |  |
| ReceivedQty | int64 |  |
| ShippedQty | int64 |  |
| ClosingStock | int64 |  |
| ReorderPoint | int64 |  |
| StockoutFlag | int64 |  |
| ExpiredQty | int64 |  |
| Inventory Risk Flag | int64 | *(calc)* IF( Inventory_Snapshots[OpeningStock] <= Inventory_Snapshots[ReorderPoint], 1, 0 ) |
| Inventory Health Status | string | *(calc)* SWITCH( TRUE(), Inventory_Snapshots[OpeningStock] <= Inventory_Snapshots[ReorderPoint], "Critical", Inventory_ |
| Inventory Coverage Band | string | *(calc)* VAR Coverage = DIVIDE( Inventory_Snapshots[OpeningStock], Inventory_Snapshots[ShippedQty] ) * 30 RETURN SWITCH |
| Expiry Risk Status | string | *(calc)* SWITCH( TRUE(), Inventory_Snapshots[ExpiredQty] >= 100, "Critical", Inventory_Snapshots[ExpiredQty] >= 50, "Hi |
| Stock Movement Status | string | *(calc)* SWITCH( TRUE(), Inventory_Snapshots[ShippedQty] >= 1000, "Fast Moving", Inventory_Snapshots[ShippedQty] >= 300 |

## Dim_Warehouse

| Column | Type | Notes |
|---|---|---|
| WarehouseID | string |  |
| WarehouseName | string |  |
| Country | string |  |
| WarehouseRegion | string |  |
| CapacityPallets | int64 |  |
| ColdStorageFlag | int64 |  |
| Capacity Utilization Band | string | *(calc)* SWITCH( TRUE(), Dim_Warehouse[CapacityPallets] >= 10000, "Mega DC", Dim_Warehouse[CapacityPallets] >= 5000, "R |
| Warehouse Type | string | *(calc)* IF( Dim_Warehouse[ColdStorageFlag] = 1, "Cold Chain", "Standard" ) |

## Dim_Supplier

| Column | Type | Notes |
|---|---|---|
| SupplierID | string |  |
| Supplier Name | string |  |
| Supplier Region | string |  |
| RiskTier | string |  |
| PlannedLeadTimeDays | int64 |  |
| Reliability Pct | double |  |
| Avg Defect Rate | double |  |
| City | string |  |
| Country | string |  |
| Latitude | double |  |
| Longitude | double |  |
| Supplier Risk Tier | string | *(calc)* SWITCH( TRUE(), Dim_Supplier[Reliability Pct] >= 97, "Low Risk", Dim_Supplier[Reliability Pct] >= 92, "Medium  |
| Lead Time Band | string | *(calc)* SWITCH( TRUE(), Dim_Supplier[PlannedLeadTimeDays] <= 3, "Fast", Dim_Supplier[PlannedLeadTimeDays] <= 7, "Stand |

## Dim_Date

| Column | Type | Notes |
|---|---|---|
| Date | dateTime |  |
| Year | int64 |  |
| Month | string |  |
| Month Number | int64 |  |
| Quarter | string |  |
| Year-Month | string |  |
| Week | int64 |  |
| Day Name | string |  |
| IsWeekend | boolean |  |
| Month Start | dateTime |  |

## Operational Issues

| Column | Type | Notes |
|---|---|---|
| Issue Type | string |  |

## Financial Bridge

| Column | Type | Notes |
|---|---|---|
| Step | string |  |
| Sort | int64 |  |

## Inventory Flow

| Column | Type | Notes |
|---|---|---|
| Flow | string |  |

## Waterfall Steps

| Column | Type | Notes |
|---|---|---|
| Impact Type | string |  |
| Sequence | int64 |  |
