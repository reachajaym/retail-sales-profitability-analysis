-- Project 1: Retail Sales & Profitability Analysis
-- Stage 2: Data Profiling & Quality Assessment
-- Dataset: Sample Superstore
-- Database: retail_sales_analysis
-- Source table: superstore_corrected
-- All profiling below applies to the 9,694 records imported into MySQL.

USE retail_sales_analysis;

-- =========================================================
-- PHASE A: DATASET VERIFICATION
-- =========================================================

-- A1. Verify the active database
SELECT DATABASE();

-- A2. Display available tables
SHOW TABLES;

-- A3. Inspect the imported table structure and column data types
DESCRIBE superstore_corrected;

-- A4. Confirm the total number of imported records
SELECT COUNT(*) AS total_records
FROM superstore_corrected;

-- A5. Confirm the number of columns in the imported table
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'retail_sales_analysis'
  AND TABLE_NAME = 'superstore_corrected';

-- A6. Review the distinct order, customer, and product counts in the imported subset
SELECT
    COUNT(DISTINCT `Order ID`) AS distinct_orders,
    COUNT(DISTINCT `Customer ID`) AS distinct_customers,
    COUNT(DISTINCT `Product ID`) AS distinct_products
FROM superstore_corrected;

-- A7. Review the order date range (dates are initially stored as text)
SELECT
    MIN(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS earliest_order_date,
    MAX(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS latest_order_date
FROM superstore_corrected;

-- A8. Review the ship date range (dates are initially stored as text)
SELECT
    MIN(STR_TO_DATE(`Ship Date`, '%m/%d/%Y')) AS earliest_ship_date,
    MAX(STR_TO_DATE(`Ship Date`, '%m/%d/%Y')) AS latest_ship_date
FROM superstore_corrected;


-- =========================================================
-- PHASE B: DATA QUALITY ASSESSMENT
-- =========================================================

-- B1. Check SQL NULL values across all 21 columns
SELECT
    SUM(`ï»¿Row ID` IS NULL) AS null_row_id,
    SUM(`Order ID` IS NULL) AS null_order_id,
    SUM(`Order Date` IS NULL) AS null_order_date,
    SUM(`Ship Date` IS NULL) AS null_ship_date,
    SUM(`Ship Mode` IS NULL) AS null_ship_mode,
    SUM(`Customer ID` IS NULL) AS null_customer_id,
    SUM(`Customer Name` IS NULL) AS null_customer_name,
    SUM(Segment IS NULL) AS null_segment,
    SUM(Country IS NULL) AS null_country,
    SUM(City IS NULL) AS null_city,
    SUM(State IS NULL) AS null_state,
    SUM(`Postal Code` IS NULL) AS null_postal_code,
    SUM(Region IS NULL) AS null_region,
    SUM(`Product ID` IS NULL) AS null_product_id,
    SUM(Category IS NULL) AS null_category,
    SUM(`Sub-Category` IS NULL) AS null_sub_category,
    SUM(`Product Name` IS NULL) AS null_product_name,
    SUM(Sales IS NULL) AS null_sales,
    SUM(Quantity IS NULL) AS null_quantity,
    SUM(Discount IS NULL) AS null_discount,
    SUM(Profit IS NULL) AS null_profit
FROM superstore_corrected;

-- B2. Check empty-string and whitespace-only values in text columns
SELECT
    SUM(TRIM(`Order ID`) = '') AS empty_order_id,
    SUM(TRIM(`Order Date`) = '') AS empty_order_date,
    SUM(TRIM(`Ship Date`) = '') AS empty_ship_date,
    SUM(TRIM(`Ship Mode`) = '') AS empty_ship_mode,
    SUM(TRIM(`Customer ID`) = '') AS empty_customer_id,
    SUM(TRIM(`Customer Name`) = '') AS empty_customer_name,
    SUM(TRIM(Segment) = '') AS empty_segment,
    SUM(TRIM(Country) = '') AS empty_country,
    SUM(TRIM(City) = '') AS empty_city,
    SUM(TRIM(State) = '') AS empty_state,
    SUM(TRIM(Region) = '') AS empty_region,
    SUM(TRIM(`Product ID`) = '') AS empty_product_id,
    SUM(TRIM(Category) = '') AS empty_category,
    SUM(TRIM(`Sub-Category`) = '') AS empty_sub_category,
    SUM(TRIM(`Product Name`) = '') AS empty_product_name
FROM superstore_corrected;

-- B3. Check total records, unique Row IDs, and duplicate Row IDs
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `ï»¿Row ID`) AS unique_row_ids,
    COUNT(*) - COUNT(DISTINCT `ï»¿Row ID`) AS duplicate_row_ids
FROM superstore_corrected;

-- B4. Check for duplicate complete records across all 21 columns
SELECT
    COUNT(*) AS duplicate_groups
FROM (
    SELECT
        `ï»¿Row ID`, `Order ID`, `Order Date`, `Ship Date`, `Ship Mode`,
        `Customer ID`, `Customer Name`, Segment, Country, City, State,
        `Postal Code`, Region, `Product ID`, Category, `Sub-Category`,
        `Product Name`, Sales, Quantity, Discount, Profit
    FROM superstore_corrected
    GROUP BY
        `ï»¿Row ID`, `Order ID`, `Order Date`, `Ship Date`, `Ship Mode`,
        `Customer ID`, `Customer Name`, Segment, Country, City, State,
        `Postal Code`, Region, `Product ID`, Category, `Sub-Category`,
        `Product Name`, Sales, Quantity, Discount, Profit
    HAVING COUNT(*) > 1
) AS duplicate_records;

-- B5. Profile records by Region
SELECT
    Region,
    COUNT(*) AS record_count
FROM superstore_corrected
GROUP BY Region
ORDER BY record_count DESC;

-- B6. Profile records by Customer Segment
SELECT
    Segment,
    COUNT(*) AS record_count
FROM superstore_corrected
GROUP BY Segment
ORDER BY record_count DESC;

-- B7. Profile records by Product Category
SELECT
    Category,
    COUNT(*) AS record_count
FROM superstore_corrected
GROUP BY Category
ORDER BY record_count DESC;

-- B8. Profile records by Ship Mode
SELECT
    `Ship Mode`,
    COUNT(*) AS record_count
FROM superstore_corrected
GROUP BY `Ship Mode`
ORDER BY record_count DESC;

-- B9. Count distinct product subcategories
SELECT
    COUNT(DISTINCT `Sub-Category`) AS distinct_subcategories
FROM superstore_corrected;

-- B10. Check the country values represented in the imported data
SELECT
    Country,
    COUNT(*) AS record_count
FROM superstore_corrected
GROUP BY Country;

-- B11. Check invalid Sales values (zero or negative)
SELECT COUNT(*) AS invalid_sales_records
FROM superstore_corrected
WHERE Sales <= 0;

-- B12. Check non-positive Quantity values
SELECT COUNT(*) AS invalid_quantity_records
FROM superstore_corrected
WHERE Quantity <= 0;

-- B13. Check Discount values outside the valid 0-to-1 range
SELECT COUNT(*) AS invalid_discount_records
FROM superstore_corrected
WHERE Discount < 0 OR Discount > 1;

-- B14. Count negative-profit and zero-profit records
SELECT
    SUM(Profit < 0) AS loss_making_records,
    SUM(Profit = 0) AS zero_profit_records,
    SUM(Profit > 0) AS profitable_records
FROM superstore_corrected;

-- B15. Check whether Ship Date occurs before Order Date
SELECT COUNT(*) AS ship_date_before_order_date
FROM superstore_corrected
WHERE STR_TO_DATE(`Ship Date`, '%m/%d/%Y')
    < STR_TO_DATE(`Order Date`, '%m/%d/%Y');

-- B16. Check Postal Code values containing fewer than five digits
SELECT COUNT(*) AS postal_codes_with_fewer_than_five_digits
FROM superstore_corrected
WHERE LENGTH(CAST(`Postal Code` AS CHAR)) < 5;


-- =========================================================
-- PHASE C: STATISTICAL PROFILING
-- =========================================================

-- C1. Calculate minimum, maximum, and average for numerical columns
SELECT
    MIN(Sales) AS min_sales,
    MAX(Sales) AS max_sales,
    AVG(Sales) AS avg_sales,
    MIN(Quantity) AS min_quantity,
    MAX(Quantity) AS max_quantity,
    AVG(Quantity) AS avg_quantity,
    MIN(Discount) AS min_discount,
    MAX(Discount) AS max_discount,
    AVG(Discount) AS avg_discount,
    MIN(Profit) AS min_profit,
    MAX(Profit) AS max_profit,
    AVG(Profit) AS avg_profit
FROM superstore_corrected;

-- C2. Calculate medians for numerical columns using ordered row positions
SELECT
    (SELECT AVG(s.Sales)
     FROM (
         SELECT Sales,
                ROW_NUMBER() OVER (ORDER BY Sales) AS row_num,
                COUNT(*) OVER () AS total_rows
         FROM superstore_corrected
     ) AS s
     WHERE s.row_num IN (FLOOR((s.total_rows + 1) / 2), FLOOR((s.total_rows + 2) / 2))
    ) AS median_sales,
    (SELECT AVG(q.Quantity)
     FROM (
         SELECT Quantity,
                ROW_NUMBER() OVER (ORDER BY Quantity) AS row_num,
                COUNT(*) OVER () AS total_rows
         FROM superstore_corrected
     ) AS q
     WHERE q.row_num IN (FLOOR((q.total_rows + 1) / 2), FLOOR((q.total_rows + 2) / 2))
    ) AS median_quantity,
    (SELECT AVG(d.Discount)
     FROM (
         SELECT Discount,
                ROW_NUMBER() OVER (ORDER BY Discount) AS row_num,
                COUNT(*) OVER () AS total_rows
         FROM superstore_corrected
     ) AS d
     WHERE d.row_num IN (FLOOR((d.total_rows + 1) / 2), FLOOR((d.total_rows + 2) / 2))
    ) AS median_discount,
    (SELECT AVG(p.Profit)
     FROM (
         SELECT Profit,
                ROW_NUMBER() OVER (ORDER BY Profit) AS row_num,
                COUNT(*) OVER () AS total_rows
         FROM superstore_corrected
     ) AS p
     WHERE p.row_num IN (FLOOR((p.total_rows + 1) / 2), FLOOR((p.total_rows + 2) / 2))
    ) AS median_profit;

-- C3. Calculate approximate quartile cut-offs using NTILE(4)
SELECT
    'Sales' AS metric,
    MIN(CASE WHEN quartile = 1 THEN value END) AS q1_group_min,
    MAX(CASE WHEN quartile = 2 THEN value END) AS q1_group_max,
    MIN(CASE WHEN quartile = 3 THEN value END) AS q3_group_min,
    MAX(CASE WHEN quartile = 4 THEN value END) AS q3_group_max
FROM (
    SELECT Sales AS value, NTILE(4) OVER (ORDER BY Sales) AS quartile
    FROM superstore_corrected
) AS sales_quartiles
UNION ALL
SELECT
    'Quantity',
    MIN(CASE WHEN quartile = 1 THEN value END),
    MAX(CASE WHEN quartile = 2 THEN value END),
    MIN(CASE WHEN quartile = 3 THEN value END),
    MAX(CASE WHEN quartile = 4 THEN value END)
FROM (
    SELECT Quantity AS value, NTILE(4) OVER (ORDER BY Quantity) AS quartile
    FROM superstore_corrected
) AS quantity_quartiles
UNION ALL
SELECT
    'Discount',
    MIN(CASE WHEN quartile = 1 THEN value END),
    MAX(CASE WHEN quartile = 2 THEN value END),
    MIN(CASE WHEN quartile = 3 THEN value END),
    MAX(CASE WHEN quartile = 4 THEN value END)
FROM (
    SELECT Discount AS value, NTILE(4) OVER (ORDER BY Discount) AS quartile
    FROM superstore_corrected
) AS discount_quartiles
UNION ALL
SELECT
    'Profit',
    MIN(CASE WHEN quartile = 1 THEN value END),
    MAX(CASE WHEN quartile = 2 THEN value END),
    MIN(CASE WHEN quartile = 3 THEN value END),
    MAX(CASE WHEN quartile = 4 THEN value END)
FROM (
    SELECT Profit AS value, NTILE(4) OVER (ORDER BY Profit) AS quartile
    FROM superstore_corrected
) AS profit_quartiles;

-- C4. Calculate IQR boundaries for Sales, Quantity, Discount, and Profit
SELECT
    metric,
    q1,
    q3,
    (q3 - q1) AS iqr,
    (q1 - 1.5 * (q3 - q1)) AS lower_boundary,
    (q3 + 1.5 * (q3 - q1)) AS upper_boundary
FROM (
    SELECT
        'Sales' AS metric,
        17.480 AS q1,
        214.950 AS q3
    UNION ALL
    SELECT 'Quantity', 2, 5
    UNION ALL
    SELECT 'Discount', 0, 0.200
    UNION ALL
    SELECT 'Profit', 1.7352, 30.0234
) AS quartile_values;

-- C5. Count potential IQR outliers using the documented approximate boundaries
SELECT
    SUM(Sales < -278.725) AS sales_lower_outliers,
    SUM(Sales > 511.155) AS sales_upper_outliers,
    SUM(Quantity < -2.5) AS quantity_lower_outliers,
    SUM(Quantity > 9.5) AS quantity_upper_outliers,
    SUM(Discount < -0.3) AS discount_lower_outliers,
    SUM(Discount > 0.5) AS discount_upper_outliers,
    SUM(Profit < -40.6971) AS profit_lower_outliers,
    SUM(Profit > 72.4557) AS profit_upper_outliers
FROM superstore_corrected;

-- C6. Calculate population standard deviation for numerical columns
SELECT
    STDDEV_POP(Sales) AS sales_stddev,
    STDDEV_POP(Quantity) AS quantity_stddev,
    STDDEV_POP(Discount) AS discount_stddev,
    STDDEV_POP(Profit) AS profit_stddev
FROM superstore_corrected;

-- C7. Calculate population variance for numerical columns
SELECT
    VAR_POP(Sales) AS sales_variance,
    VAR_POP(Quantity) AS quantity_variance,
    VAR_POP(Discount) AS discount_variance,
    VAR_POP(Profit) AS profit_variance
FROM superstore_corrected;
