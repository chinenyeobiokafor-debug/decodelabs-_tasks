/*
====================================================
DECODELABS DATA ANALYTICS INTERNSHIP
PROJECT 3: SQL DATA ANALYSIS

Analyst: Chinenye Judith Obiokafor
Database: decodeLabs Project 3
Table: Order_Data

Objective:
To use SQL queries to extract meaningful insights
from the dataset through filtering, grouping,
sorting and aggregation.
====================================================
*/

[decodeLabs Project 3];
/*
====================================================
SECTION 2: DATA EXPLORATION AND VALIDATION
====================================================
*/

-- 2.1 Preview the dataset
SELECT *
FROM dbo.Order_Data;


-- 2.2 Count total records
SELECT COUNT(*) AS Total_Records
FROM dbo.Order_Data;


-- 2.3 Check table columns and data types
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Order_Data'
ORDER BY ORDINAL_POSITION;


-- 2.4 Check for duplicate OrderIDs
SELECT
    OrderID,
    COUNT(*) AS Duplicate_Count
FROM dbo.Order_Data
GROUP BY OrderID
HAVING COUNT(*) > 1;


-- 2.5 Check for missing values
SELECT
    COUNT(*) - COUNT(OrderID) AS Missing_OrderID,
    COUNT(*) - COUNT(Date) AS Missing_Date,
    COUNT(*) - COUNT(CustomerID) AS Missing_CustomerID,
    COUNT(*) - COUNT(Product) AS Missing_Product,
    COUNT(*) - COUNT(Quantity) AS Missing_Quantity,
    COUNT(*) - COUNT(UnitPrice) AS Missing_UnitPrice,
    COUNT(*) - COUNT(ShippingAddress) AS Missing_ShippingAddress,
    COUNT(*) - COUNT(PaymentMethod) AS Missing_PaymentMethod,
    COUNT(*) - COUNT(OrderStatus) AS Missing_OrderStatus,
    COUNT(*) - COUNT(TrackingNumber) AS Missing_TrackingNumber,
    COUNT(*) - COUNT(ItemsInCart) AS Missing_ItemsInCart,
    COUNT(*) - COUNT(CouponCode) AS Missing_CouponCode,
    COUNT(*) - COUNT(ReferralSource) AS Missing_ReferralSource,
    COUNT(*) - COUNT(TotalPrice) AS Missing_TotalPrice
FROM dbo.Order_Data;


-- 2.6 Check Unknown Coupon Codes
SELECT COUNT(*) AS Unknown_CouponCodes
FROM dbo.Order_Data
WHERE CouponCode = 'Unknown';
/*
====================================================
SECTION 3: SQL DATA ANALYSIS
====================================================
*/

-- 3.1 Overall Sales Performance
SELECT
    COUNT(OrderID) AS Total_Orders,
    SUM(TotalPrice) AS Total_Revenue,
    AVG(TotalPrice) AS Average_Order_Value,
    MAX(TotalPrice) AS Highest_Order_Value,
    MIN(TotalPrice) AS Lowest_Order_Value
FROM dbo.Order_Data;


-- 3.2 Product Performance Analysis
SELECT
    Product,
    COUNT(OrderID) AS Number_of_Orders,
    SUM(TotalPrice) AS Total_Revenue,
    AVG(TotalPrice) AS Average_Revenue
FROM dbo.Order_Data
GROUP BY Product
ORDER BY Total_Revenue DESC;


-- 3.3 Payment Method Analysis
SELECT
    PaymentMethod,
    COUNT(OrderID) AS Number_of_Orders,
    SUM(TotalPrice) AS Total_Revenue,
    AVG(TotalPrice) AS Average_Order_Value
FROM dbo.Order_Data
GROUP BY PaymentMethod
ORDER BY Number_of_Orders DESC;


-- 3.4 Filter Credit Card Transactions using WHERE
SELECT
    OrderID,
    Date,
    Product,
    PaymentMethod,
    TotalPrice
FROM dbo.Order_Data
WHERE PaymentMethod = 'Credit Card';


-- 3.5 Identify Products with More Than 170 Orders using HAVING
SELECT
    Product,
    COUNT(OrderID) AS Number_of_Orders,
    SUM(TotalPrice) AS Total_Revenue
FROM dbo.Order_Data
GROUP BY Product
HAVING COUNT(OrderID) > 170
ORDER BY Number_of_Orders DESC;


-- 3.6 Calculate Product Revenue Contribution
SELECT
    Product,
    SUM(TotalPrice) AS Total_Revenue,
    CAST(
        SUM(TotalPrice) * 100.0 /
        (SELECT SUM(TotalPrice)
         FROM dbo.Order_Data)
        AS DECIMAL(10,2)
    ) AS Revenue_Contribution_Percentage
FROM dbo.Order_Data
GROUP BY Product
ORDER BY Total_Revenue DESC;