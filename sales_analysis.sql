USE SalesAnalytics;

--------------------------------------------------
-- 1. Total Sales KPI
--------------------------------------------------

SELECT 
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales_data;


--------------------------------------------------
-- 2. Sales by Category
--------------------------------------------------

SELECT 
    Category,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales_data
GROUP BY Category
ORDER BY total_sales DESC;


--------------------------------------------------
-- 3. Sales by Region
--------------------------------------------------

SELECT 
    Region,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales_data
GROUP BY Region
ORDER BY total_sales DESC;


--------------------------------------------------
-- 4. Top 10 Customers
--------------------------------------------------

SELECT TOP 10
    Customer_Name,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales_data
GROUP BY Customer_Name
ORDER BY total_sales DESC;


--------------------------------------------------
-- 5. Monthly Sales Trend
--------------------------------------------------

SELECT
    YEAR(CONVERT(date, Order_Date, 103)) AS sales_year,
    MONTH(CONVERT(date, Order_Date, 103)) AS sales_month,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales_data
GROUP BY
    YEAR(CONVERT(date, Order_Date, 103)),
    MONTH(CONVERT(date, Order_Date, 103))
ORDER BY sales_year, sales_month;


--------------------------------------------------
-- 6. Shipping Performance Analysis
--------------------------------------------------

SELECT
    Ship_Mode,
    AVG(
        DATEDIFF(
            DAY,
            CONVERT(date, Order_Date, 103),
            CONVERT(date, Ship_Date, 103)
        )
    ) AS avg_shipping_days
FROM sales_data
GROUP BY Ship_Mode
ORDER BY avg_shipping_days;


--------------------------------------------------
-- 7. Top 10 Products
--------------------------------------------------

SELECT TOP 10
    Product_Name,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales_data
GROUP BY Product_Name
ORDER BY total_sales DESC;