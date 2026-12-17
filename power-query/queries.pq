// Power Query (M) for each table loaded from the challenge workbook.
// The local file path is replaced with a SourcePath parameter.

// ===== Dim_Channel =====
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    Dim_Channel_Sheet = Source{[Item="Dim_Channel",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Dim_Channel_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Channel", type text}}),
    #"Removed Duplicates" = Table.Distinct(#"Changed Type"),
    #"Added Index" = Table.AddIndexColumn(#"Removed Duplicates", "Index", 0, 1, Int64.Type),
    #"Changed Type1" = Table.TransformColumnTypes(#"Added Index",{{"Channel", type text}, {"Index", Int64.Type}})
in
    #"Changed Type1"

// ===== Dim_Customer =====
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    Dim_Customer_Sheet = Source{[Item="Dim_Customer",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Dim_Customer_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"CustomerID", type text}, {"CustomerName", type text}, {"CustomerSegment", type text}, {"Country", type text}, {"City", type text}, {"SalesRegion", type text}, {"Priority", type text}})
in
    #"Changed Type"

// ===== Dim_Product =====
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    Dim_Product_Sheet = Source{[Item="Dim_Product",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Dim_Product_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"ProductID", type text}, {"Category", type text}, {"Subcategory", type text}, {"Brand", type text}, {"ProductName", type text}, {"ShelfLifeDays", Int64.Type}, {"StorageType", type text}, {"UnitWeightKg", type number}, {"ListPrice", type number}, {"StandardCost", type number}})
in
    #"Changed Type"

// ===== Fact_Orders =====
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    Fact_Orders_Sheet = Source{[Item="Fact_Orders",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Fact_Orders_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"OrderID", type text}, {"OrderDate", type date}, {"RequiredDate", type date}, {"ShipDate", type date}, {"ProductID", type text}, {"CustomerID", type text}, {"Channel", type text}, {"SupplierID", type text}, {"WarehouseID", type text}, {"OrderQty", Int64.Type}, {"UnitPrice", type number}, {"DiscountPct", type number}, {"Revenue", type number}, {"UnitCost", type number}, {"COGS", type number}, {"GrossProfit", type number}, {"OTIF_Flag", Int64.Type}, {"LateDays", Int64.Type}, {"StockoutFlag", Int64.Type}, {"ReturnQty", Int64.Type}, {"WasteQty", Int64.Type}, {"QualityIssueFlag", Int64.Type}, {"PromoFlag", Int64.Type}})
in
    #"Changed Type"

// ===== Inventory_Snapshots =====
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    Inventory_Snapshots_Sheet = Source{[Item="Inventory_Snapshots",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Inventory_Snapshots_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"SnapshotMonth", type date}, {"ProductID", type text}, {"WarehouseID", type text}, {"OpeningStock", Int64.Type}, {"ReceivedQty", Int64.Type}, {"ShippedQty", Int64.Type}, {"ClosingStock", Int64.Type}, {"ReorderPoint", Int64.Type}, {"StockoutFlag", Int64.Type}}),
    #"Reversed Rows" = Table.ReverseRows(#"Changed Type"),
    #"Changed Type1" = Table.TransformColumnTypes(#"Reversed Rows",{{"ProductID", type text}, {"ReceivedQty", Int64.Type}, {"ShippedQty", Int64.Type}, {"ExpiredQty", Int64.Type}}),
    #"Added Custom" = Table.AddColumn(#"Changed Type1", "SnapshotDate", each Date.FromText([SnapshotMonth] & "-01")),
    #"Removed Columns" = Table.RemoveColumns(#"Added Custom",{"SnapshotDate"})
in
    #"Removed Columns"

// ===== Dim_Warehouse =====
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    Dim_Warehouse_Sheet = Source{[Item="Dim_Warehouse",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Dim_Warehouse_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"WarehouseID", type text}, {"WarehouseName", type text}, {"Country", type text}, {"WarehouseRegion", type text}, {"CapacityPallets", Int64.Type}, {"ColdStorageFlag", Int64.Type}})
in
    #"Changed Type"

// ===== Dim_Supplier =====
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    Dim_Supplier_Sheet = Source{[Item="Dim_Supplier",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Dim_Supplier_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"SupplierID", type text}, {"SupplierName", type text}, {"SupplierRegion", type text}, {"RiskTier", type text}, {"PlannedLeadTimeDays", Int64.Type}, {"ReliabilityPct", type number}, {"AvgDefectRate", type number}, {"City", type text}, {"Country", type text}, {"Latitude", type number}, {"Longitude", type number}}),
    #"Renamed Columns" = Table.RenameColumns(#"Changed Type",{{"SupplierName", "Supplier Name"}, {"SupplierRegion", "Supplier Region"}, {"ReliabilityPct", "Reliability Pct"}, {"AvgDefectRate", "Avg Defect Rate"}})
in
    #"Renamed Columns"
