-- Primeor Solutions | Level 2 SQL Analysis
-- Database: primeor_analysis
-- Source table: primeor_sales (51,271 imported rows)
-- This file contains the SQL queries for the Level 2 SQL tasks.
-- Run in MySQL Workbench after connecting to your local MySQL server.

USE `primeor_analysis`;

-- Task 1: Top 10 profitable products
SELECT
    `product_id`,
    `product_name`,
    SUM(`profit`) AS `total_profit`,
    SUM(`sales`) AS `total_sales`
FROM `primeor_sales`
GROUP BY `product_id`, `product_name`
ORDER BY `total_profit` DESC
LIMIT 10;

-- Task 2: Top 10 customers by sales
SELECT
    `customer_name`,
    SUM(`sales`) AS `total_sales`
FROM `primeor_sales`
WHERE `customer_name` IS NOT NULL
GROUP BY `customer_name`
ORDER BY `total_sales` DESC
LIMIT 10;

-- Task 3: Region-wise total sales
SELECT
    `region`,
    SUM(`sales`) AS `total_sales`
FROM `primeor_sales`
GROUP BY `region`
ORDER BY `total_sales` DESC;

-- Task 4: Category-wise average profit per dataset row
SELECT
    `category`,
    ROUND(AVG(`profit`), 2) AS `average_profit_per_row`
FROM `primeor_sales`
GROUP BY `category`
ORDER BY `average_profit_per_row` DESC;

-- Task 5: Highest-discount category (compared by average discount)
SELECT
    `category`,
    ROUND(AVG(`discount`) * 100, 2) AS `average_discount_percent`
FROM `primeor_sales`
GROUP BY `category`
ORDER BY `average_discount_percent` DESC;

-- Task 6: Orders with negative total profit
SELECT
    `order_id`,
    ROUND(SUM(`sales`), 2) AS `order_sales`,
    ROUND(SUM(`profit`), 2) AS `order_profit`
FROM `primeor_sales`
GROUP BY `order_id`
HAVING SUM(`profit`) < 0
ORDER BY `order_profit` ASC;

-- Task 7: Monthly sales trend
SELECT
    DATE_FORMAT(`order_date`, '%Y-%m') AS `sales_month`,
    ROUND(SUM(`sales`), 2) AS `total_sales`
FROM `primeor_sales`
GROUP BY DATE_FORMAT(`order_date`, '%Y-%m')
ORDER BY `sales_month`;

-- Task 8: Market-wise revenue analysis
SELECT
    `market`,
    ROUND(SUM(`sales`), 2) AS `total_revenue`
FROM `primeor_sales`
GROUP BY `market`
ORDER BY `total_revenue` DESC;

-- Task 9: Top-performing sub-categories (ranked by total profit)
SELECT
    `sub_category`,
    ROUND(SUM(`sales`), 2) AS `total_sales`,
    ROUND(SUM(`profit`), 2) AS `total_profit`
FROM `primeor_sales`
GROUP BY `sub_category`
ORDER BY `total_profit` DESC
LIMIT 10;

-- Task 10: Shipping mode usage analysis
-- Counts unique orders per shipping mode, rather than individual product rows.
SELECT
    `ship_mode`,
    COUNT(DISTINCT `order_id`) AS `number_of_orders`
FROM `primeor_sales`
GROUP BY `ship_mode`
ORDER BY `number_of_orders` DESC;
