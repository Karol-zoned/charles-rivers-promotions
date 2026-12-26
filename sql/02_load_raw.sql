-- 02_load_raw.sql
-- Generated from the CSV headers. Loads the original files into raw, all columns as text.


DROP TABLE IF EXISTS raw.Customer;

CREATE TABLE raw.Customer (
    [CustomerID] NVARCHAR(255),
    [CustomerName] NVARCHAR(255),
    [ContactName] NVARCHAR(255),
    [Address] NVARCHAR(255),
    [City] NVARCHAR(255),
    [State] NVARCHAR(255),
    [PostalCode] NVARCHAR(255),
    [Country] NVARCHAR(255),
    [Phone] NVARCHAR(255),
    [Email] NVARCHAR(255),
    [CreditLimit] NVARCHAR(255),
    [PaymentTerms] NVARCHAR(255),
    [CustomerSince] NVARCHAR(255),
    [SalesRepEmployeeID] NVARCHAR(255),
    [CustomerSegment] NVARCHAR(255),
    [Industry] NVARCHAR(255),
    [Region] NVARCHAR(255),
    [IsActive] NVARCHAR(255)
);

BULK INSERT raw.Customer
FROM 'D:\promotion-sales-project\data_raw\Customer.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');


DROP TABLE IF EXISTS raw.Item;

CREATE TABLE raw.Item (
    [ItemID] NVARCHAR(255),
    [ItemCode] NVARCHAR(255),
    [ItemName] NVARCHAR(255),
    [ItemGroup] NVARCHAR(255),
    [ItemType] NVARCHAR(255),
    [StandardCost] NVARCHAR(255),
    [ListPrice] NVARCHAR(255),
    [UnitOfMeasure] NVARCHAR(255),
    [SupplyMode] NVARCHAR(255),
    [ProductionLeadTimeDays] NVARCHAR(255),
    [StandardLaborHoursPerUnit] NVARCHAR(255),
    [StandardDirectLaborCost] NVARCHAR(255),
    [StandardVariableOverheadCost] NVARCHAR(255),
    [StandardFixedOverheadCost] NVARCHAR(255),
    [StandardConversionCost] NVARCHAR(255),
    [RoutingID] NVARCHAR(255),
    [InventoryAccountID] NVARCHAR(255),
    [RevenueAccountID] NVARCHAR(255),
    [COGSAccountID] NVARCHAR(255),
    [PurchaseVarianceAccountID] NVARCHAR(255),
    [TaxCategory] NVARCHAR(255),
    [CollectionName] NVARCHAR(255),
    [StyleFamily] NVARCHAR(255),
    [PrimaryMaterial] NVARCHAR(255),
    [Finish] NVARCHAR(255),
    [Color] NVARCHAR(255),
    [SizeDescriptor] NVARCHAR(255),
    [LifecycleStatus] NVARCHAR(255),
    [LaunchDate] NVARCHAR(255),
    [IsActive] NVARCHAR(255)
);

BULK INSERT raw.Item
FROM 'D:\promotion-sales-project\data_raw\Item.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');


DROP TABLE IF EXISTS raw.PriceList;

CREATE TABLE raw.PriceList (
    [PriceListID] NVARCHAR(255),
    [PriceListName] NVARCHAR(255),
    [ScopeType] NVARCHAR(255),
    [CustomerID] NVARCHAR(255),
    [CustomerSegment] NVARCHAR(255),
    [EffectiveStartDate] NVARCHAR(255),
    [EffectiveEndDate] NVARCHAR(255),
    [CurrencyCode] NVARCHAR(255),
    [Status] NVARCHAR(255),
    [ApprovedByEmployeeID] NVARCHAR(255),
    [ApprovedDate] NVARCHAR(255)
);

BULK INSERT raw.PriceList
FROM 'D:\promotion-sales-project\data_raw\PriceList.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');


DROP TABLE IF EXISTS raw.PriceListLine;

CREATE TABLE raw.PriceListLine (
    [PriceListLineID] NVARCHAR(255),
    [PriceListID] NVARCHAR(255),
    [ItemID] NVARCHAR(255),
    [MinimumQuantity] NVARCHAR(255),
    [UnitPrice] NVARCHAR(255),
    [MinimumUnitPrice] NVARCHAR(255),
    [Status] NVARCHAR(255)
);

BULK INSERT raw.PriceListLine
FROM 'D:\promotion-sales-project\data_raw\PriceListLine.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');


DROP TABLE IF EXISTS raw.PromotionProgram;

CREATE TABLE raw.PromotionProgram (
    [PromotionID] NVARCHAR(255),
    [PromotionCode] NVARCHAR(255),
    [PromotionName] NVARCHAR(255),
    [ScopeType] NVARCHAR(255),
    [CustomerSegment] NVARCHAR(255),
    [ItemGroup] NVARCHAR(255),
    [CollectionName] NVARCHAR(255),
    [DiscountPct] NVARCHAR(255),
    [EffectiveStartDate] NVARCHAR(255),
    [EffectiveEndDate] NVARCHAR(255),
    [Status] NVARCHAR(255),
    [ApprovedByEmployeeID] NVARCHAR(255),
    [ApprovedDate] NVARCHAR(255)
);

BULK INSERT raw.PromotionProgram
FROM 'D:\promotion-sales-project\data_raw\PromotionProgram.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');


DROP TABLE IF EXISTS raw.SalesInvoice;

CREATE TABLE raw.SalesInvoice (
    [SalesInvoiceID] NVARCHAR(255),
    [InvoiceNumber] NVARCHAR(255),
    [InvoiceDate] NVARCHAR(255),
    [DueDate] NVARCHAR(255),
    [SalesOrderID] NVARCHAR(255),
    [CustomerID] NVARCHAR(255),
    [SubTotal] NVARCHAR(255),
    [FreightAmount] NVARCHAR(255),
    [TaxAmount] NVARCHAR(255),
    [GrandTotal] NVARCHAR(255),
    [Status] NVARCHAR(255),
    [PaymentDate] NVARCHAR(255)
);

BULK INSERT raw.SalesInvoice
FROM 'D:\promotion-sales-project\data_raw\SalesInvoice.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');


DROP TABLE IF EXISTS raw.SalesInvoiceLine;

CREATE TABLE raw.SalesInvoiceLine (
    [SalesInvoiceLineID] NVARCHAR(255),
    [SalesInvoiceID] NVARCHAR(255),
    [SalesOrderLineID] NVARCHAR(255),
    [ShipmentLineID] NVARCHAR(255),
    [LineNumber] NVARCHAR(255),
    [ItemID] NVARCHAR(255),
    [Quantity] NVARCHAR(255),
    [BaseListPrice] NVARCHAR(255),
    [UnitPrice] NVARCHAR(255),
    [Discount] NVARCHAR(255),
    [LineTotal] NVARCHAR(255),
    [PriceListLineID] NVARCHAR(255),
    [PromotionID] NVARCHAR(255),
    [PriceOverrideApprovalID] NVARCHAR(255),
    [PricingMethod] NVARCHAR(255)
);

BULK INSERT raw.SalesInvoiceLine
FROM 'D:\promotion-sales-project\data_raw\SalesInvoiceLine.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');


DROP TABLE IF EXISTS raw.SalesReturn;

CREATE TABLE raw.SalesReturn (
    [SalesReturnID] NVARCHAR(255),
    [ReturnNumber] NVARCHAR(255),
    [ReturnDate] NVARCHAR(255),
    [CustomerID] NVARCHAR(255),
    [SalesOrderID] NVARCHAR(255),
    [WarehouseID] NVARCHAR(255),
    [ReceivedByEmployeeID] NVARCHAR(255),
    [ReasonCode] NVARCHAR(255),
    [Status] NVARCHAR(255)
);

BULK INSERT raw.SalesReturn
FROM 'D:\promotion-sales-project\data_raw\SalesReturn.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');


DROP TABLE IF EXISTS raw.SalesReturnLine;

CREATE TABLE raw.SalesReturnLine (
    [SalesReturnLineID] NVARCHAR(255),
    [SalesReturnID] NVARCHAR(255),
    [ShipmentLineID] NVARCHAR(255),
    [LineNumber] NVARCHAR(255),
    [ItemID] NVARCHAR(255),
    [QuantityReturned] NVARCHAR(255),
    [ExtendedStandardCost] NVARCHAR(255)
);

BULK INSERT raw.SalesReturnLine
FROM 'D:\promotion-sales-project\data_raw\SalesReturnLine.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');
