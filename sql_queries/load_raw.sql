-- Loads the original CSV files into the raw schema, unchanged.
-- All columns are text; data types are fixed in staging.

DROP TABLE IF EXISTS raw.PromotionProgram;

CREATE TABLE raw.PromotionProgram (
    PromotionID          NVARCHAR(255),
    PromotionCode        NVARCHAR(255),
    PromotionName        NVARCHAR(255),
    ScopeType            NVARCHAR(255),
    CustomerSegment      NVARCHAR(255),
    ItemGroup            NVARCHAR(255),
    CollectionName       NVARCHAR(255),
    DiscountPct          NVARCHAR(255),
    EffectiveStartDate   NVARCHAR(255),
    EffectiveEndDate     NVARCHAR(255),
    Status               NVARCHAR(255),
    ApprovedByEmployeeID NVARCHAR(255),
    ApprovedDate         NVARCHAR(255)
);

BULK INSERT raw.PromotionProgram
FROM 'D:\promotion-sales-project\data_raw\PromotionProgram.csv'
WITH (
    FORMAT = 'CSV',       
    FIRSTROW = 2,         
    CODEPAGE = '65001'    
);

SELECT * FROM raw.PromotionProgram;  

DROP TABLE IF EXISTS raw.Customer;

CREATE TABLE raw.Customer (
    CustomerID           NVARCHAR(255),
    CustomerName         NVARCHAR(255),
    ContactName          NVARCHAR(255),
    Address              NVARCHAR(255),
    City                 NVARCHAR(255),
    State                NVARCHAR(255),
    PostalCode           NVARCHAR(255),
    Country              NVARCHAR(255),
    Phone                NVARCHAR(255),
    Email                NVARCHAR(255),
    CreditLimit          NVARCHAR(255),
    PaymentTerms         NVARCHAR(255),
    CustomerSince        NVARCHAR(255),
    SalesRepEmployeeID   NVARCHAR(255),
    CustomerSegment      NVARCHAR(255),
    Industry             NVARCHAR(255),
    Region               NVARCHAR(255),
    IsActive             NVARCHAR(255)
);

BULK INSERT raw.Customer
FROM 'D:\promotion-sales-project\data_raw\Customer.csv'
WITH (
    FORMAT = 'CSV',       
    FIRSTROW = 2,         
    CODEPAGE = '65001',
    ROWTERMINATOR = '0x0a'

);

SELECT * FROM raw.Customer;  