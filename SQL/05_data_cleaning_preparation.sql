-- Project 1: Retail Sales & Profitability Analysis
-- Stage 3: Data Cleaning, Preparation & Business Analysis
-- Database: retail_sales_analysis
-- Source table: superstore_corrected
-- Working table: superstore_cleaned

USE retail_sales_analysis;

-- =========================================================
-- TASK 1: CREATE AND VERIFY THE CLEANED WORKING TABLE
-- =========================================================

-- 1.1 Create a separate working table with the same structure as the source table
CREATE TABLE IF NOT EXISTS superstore_cleaned
LIKE superstore_corrected;

-- 1.2 Empty the working table before reloading it (prevents duplicate rows on reruns)
TRUNCATE TABLE superstore_cleaned;

-- 1.3 Copy all imported records into the cleaned working table
INSERT INTO superstore_cleaned
SELECT *
FROM superstore_corrected;

-- 1.4 Verify the number of records in the cleaned working table
SELECT COUNT(*) AS total_records
FROM superstore_cleaned;

-- 1.5 Compare the source and cleaned table record counts
SELECT
    (SELECT COUNT(*) FROM superstore_corrected) AS source_records,
    (SELECT COUNT(*) FROM superstore_cleaned) AS cleaned_records;


-- =========================================================
-- TASK 2: COLUMN NAME CORRECTION
-- =========================================================

-- 2.1 Correct the imported Row ID column name by removing the BOM characters
ALTER TABLE superstore_cleaned
CHANGE COLUMN `ï»¿Row ID` `Row ID` INT;

-- =========================================================
-- TASK 3: DATE CLEANING AND PREPARATION
-- =========================================================

-- 3.1 Check whether Order Date values can be converted to dates
SELECT COUNT(*) AS invalid_order_dates
FROM superstore_cleaned
WHERE STR_TO_DATE(`Order Date`, '%m/%d/%Y') IS NULL;

-- 3.2 Check whether Ship Date values can be converted to dates
SELECT COUNT(*) AS invalid_ship_dates
FROM superstore_cleaned
WHERE STR_TO_DATE(`Ship Date`, '%m/%d/%Y') IS NULL;

-- 3.3 Convert Order Date text values into MySQL DATE values
UPDATE superstore_cleaned
SET `Order Date` = DATE_FORMAT(
    STR_TO_DATE(`Order Date`, '%m/%d/%Y'),
    '%Y-%m-%d'
);

-- 3.4 Convert Ship Date text values into MySQL DATE values
UPDATE superstore_cleaned
SET `Ship Date` = DATE_FORMAT(
    STR_TO_DATE(`Ship Date`, '%m/%d/%Y'),
    '%Y-%m-%d'
);

-- 3.5 Change Order Date and Ship Date columns to DATE data type
ALTER TABLE superstore_cleaned
MODIFY COLUMN `Order Date` DATE,
MODIFY COLUMN `Ship Date` DATE;

-- 3.6 Verify the prepared date ranges
SELECT
    MIN(`Order Date`) AS earliest_order_date,
    MAX(`Order Date`) AS latest_order_date,
    MIN(`Ship Date`) AS earliest_ship_date,
    MAX(`Ship Date`) AS latest_ship_date
FROM superstore_cleaned;

-- 3.7 Confirm that no Ship Date occurs before Order Date
SELECT COUNT(*) AS ship_date_before_order_date
FROM superstore_cleaned
WHERE `Ship Date` < `Order Date`;


-- =========================================================
-- TASK 4: POSTAL CODE CLEANING AND PREPARATION
-- =========================================================

-- 4.1 Review Postal Code values with fewer than five digits
SELECT COUNT(*) AS postal_codes_with_fewer_than_five_digits
FROM superstore_cleaned
WHERE LENGTH(CAST(`Postal Code` AS CHAR)) < 5;

-- 4.2 Change Postal Code from a numeric type to text
ALTER TABLE superstore_cleaned
MODIFY COLUMN `Postal Code` VARCHAR(10);

-- 4.3 Verify the Postal Code data type
DESCRIBE superstore_cleaned;

-- 4.4 Review Postal Code values after conversion
SELECT DISTINCT `Postal Code`
FROM superstore_cleaned
ORDER BY `Postal Code`;


-- =========================================================
-- TASK 5: NUMERIC DATA TYPE PREPARATION
-- =========================================================

-- 5.1 Review the current numeric column definitions
DESCRIBE superstore_cleaned;

-- 5.2 Convert Sales, Discount, and Profit to decimal data types
ALTER TABLE superstore_cleaned
MODIFY COLUMN Sales DECIMAL(10,3),
MODIFY COLUMN Discount DECIMAL(4,3),
MODIFY COLUMN Profit DECIMAL(10,3);

-- 5.3 Verify the prepared numeric data types
DESCRIBE superstore_cleaned;

-- 5.4 Review the numerical ranges after preparation
SELECT
    MIN(Sales) AS min_sales,
    MAX(Sales) AS max_sales,
    MIN(Quantity) AS min_quantity,
    MAX(Quantity) AS max_quantity,
    MIN(Discount) AS min_discount,
    MAX(Discount) AS max_discount,
    MIN(Profit) AS min_profit,
    MAX(Profit) AS max_profit
FROM superstore_cleaned;


-- =========================================================
-- TASK 6: FINAL DATA PREPARATION VALIDATION
-- =========================================================

-- 7.1 Verify the final cleaned dataset dimensions
SELECT COUNT(*) AS total_records
FROM superstore_cleaned;

-- 7.2 Verify distinct orders, customers, and products
SELECT
    COUNT(DISTINCT `Order ID`) AS distinct_orders,
    COUNT(DISTINCT `Customer ID`) AS distinct_customers,
    COUNT(DISTINCT `Product ID`) AS distinct_products
FROM superstore_cleaned;

-- 7.3 Verify category and subcategory counts
SELECT
    COUNT(DISTINCT Category) AS distinct_categories,
    COUNT(DISTINCT `Sub-Category`) AS distinct_subcategories
FROM superstore_cleaned;

-- 7.4 Classify product-line records by profitability
SELECT
    CASE
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss-making'
        ELSE 'Zero-profit'
    END AS profit_status,
    COUNT(*) AS record_count
FROM superstore_cleaned
GROUP BY profit_status
ORDER BY record_count DESC;

-- 7.5 Validate core business KPIs
SELECT
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 3) AS profit_margin_percentage,
    ROUND(SUM(Sales) / COUNT(DISTINCT `Order ID`), 2) AS average_order_value
FROM superstore_cleaned;


-- =========================================================
-- TASK 7: BUSINESS ANALYSIS
-- =========================================================

-- 7.1 Calculate overall business performance KPIs
SELECT
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 3) AS profit_margin_percentage,
    ROUND(SUM(Sales) / COUNT(DISTINCT `Order ID`), 2) AS average_order_value,
    ROUND(SUM(Sales) / COUNT(*), 3) AS average_sales_per_product_line,
    ROUND(SUM(Profit) / COUNT(DISTINCT `Order ID`), 3) AS average_profit_per_order,
    COUNT(DISTINCT `Product ID`) AS distinct_products,
    COUNT(*) AS product_line_records
FROM superstore_cleaned;

-- 7.2 Analyse sales, profit, and profit margin by Category
SELECT
    Category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY Category
ORDER BY total_sales DESC;

-- 7.3 Analyse sales, profit, and profit margin by Sub-Category
SELECT
    `Sub-Category`,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY `Sub-Category`
ORDER BY total_profit DESC;

-- 7.4 Identify the highest-sales and highest-profit products
SELECT
    `Product ID`,
    `Product Name`,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore_cleaned
GROUP BY `Product ID`, `Product Name`
ORDER BY total_sales DESC
LIMIT 10;

-- 7.5 Identify the top 10 products by profit
SELECT
    `Product ID`,
    `Product Name`,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore_cleaned
GROUP BY `Product ID`, `Product Name`
ORDER BY total_profit DESC
LIMIT 10;

-- 7.6 Identify loss-making products
SELECT
    `Product ID`,
    `Product Name`,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore_cleaned
GROUP BY `Product ID`, `Product Name`
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;

-- 7.7 Analyse sales, profit, and profit margin by Region
SELECT
    Region,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY Region
ORDER BY total_sales DESC;

-- 7.8 Analyse sales and profit by State
SELECT
    State,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore_cleaned
GROUP BY State
ORDER BY total_sales DESC;

-- 7.9 Analyse profit margin by State
SELECT
    State,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY State
ORDER BY profit_margin_percentage DESC;

-- 7.10 Analyse sales, profit, and profit margin by Customer Segment
SELECT
    Segment,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY Segment
ORDER BY total_sales DESC;

-- 7.11 Identify the top 10 customers by sales
SELECT
    `Customer ID`,
    `Customer Name`,
    SUM(Sales) AS total_sales
FROM superstore_cleaned
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_sales DESC
LIMIT 10;

-- 7.12 Identify the top 10 customers by profit
SELECT
    `Customer ID`,
    `Customer Name`,
    SUM(Profit) AS total_profit
FROM superstore_cleaned
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_profit DESC
LIMIT 10;

-- 7.13 Analyse sales and profit by discount level
SELECT
    Discount,
    COUNT(*) AS product_line_records,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(AVG(Profit), 2) AS average_profit
FROM superstore_cleaned
GROUP BY Discount
ORDER BY Discount;

-- 7.14 Compare discounted and non-discounted product-line records
SELECT
    CASE
        WHEN Discount > 0 THEN 'Discounted'
        ELSE 'No discount'
    END AS discount_status,
    COUNT(*) AS product_line_records,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY discount_status;

-- 7.15 Calculate the correlation between Discount and Profit
SELECT
    ROUND(
        (COUNT(*) * SUM(Discount * Profit) - SUM(Discount) * SUM(Profit)) /
        SQRT(
            (COUNT(*) * SUM(Discount * Discount) - POW(SUM(Discount), 2)) *
            (COUNT(*) * SUM(Profit * Profit) - POW(SUM(Profit), 2))
        ),
        3
    ) AS discount_profit_correlation
FROM superstore_cleaned;

-- 7.16 Analyse yearly sales and profit trends
SELECT
    YEAR(`Order Date`) AS order_year,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;

-- 7.17 Analyse monthly sales and profit trends
SELECT
    YEAR(`Order Date`) AS order_year,
    MONTH(`Order Date`) AS order_month,
    DATE_FORMAT(`Order Date`, '%b %Y') AS month_year,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore_cleaned
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`),
    DATE_FORMAT(`Order Date`, '%b %Y')
ORDER BY order_year, order_month;

-- 7.18 Compare profit-making, loss-making, and zero-profit records
SELECT
    CASE
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss-making'
        ELSE 'Zero-profit'
    END AS profit_status,
    COUNT(*) AS product_line_records,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM superstore_cleaned), 2) AS percentage_of_records
FROM superstore_cleaned
GROUP BY profit_status
ORDER BY product_line_records DESC;

-- 6.36 Calculate Revenue Contribution of the Top 10 Customers
SELECT
    ROUND(SUM(top_customers.total_sales), 2) AS top_10_customer_sales,
    ROUND(
        SUM(top_customers.total_sales) /
        (SELECT SUM(Sales) FROM superstore_cleaned) * 100,
        2
    ) AS revenue_contribution_percentage
FROM
(
    SELECT
        `Customer ID`,
        SUM(Sales) AS total_sales
    FROM superstore_cleaned
    GROUP BY `Customer ID`
    ORDER BY total_sales DESC
    LIMIT 10
) AS top_customers;
