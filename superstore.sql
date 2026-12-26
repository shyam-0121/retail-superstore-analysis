-- Superstore sales analysis (MySQL 8)
-- Load the data first: run mysql_load.py

USE superstore_db;

-- 1. Sanity check: line items and unique orders
SELECT COUNT(*) AS line_items, COUNT(DISTINCT order_id) AS orders
FROM superstore_sales;

-- 2. Business KPIs
SELECT ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) * 100 / SUM(sales), 2) AS profit_margin_pct
FROM superstore_sales;

-- 3. Sales and profit by category
SELECT category, ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY category
ORDER BY total_sales DESC;

-- 4. Region performance
SELECT region, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;

-- 5. Monthly sales trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month,
       ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY order_month
ORDER BY order_month;

-- 6. Top 10 products by profit
SELECT product_name, ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 7. Customer segments
SELECT segment, COUNT(DISTINCT customer_id) AS customers,
       ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY segment
ORDER BY total_sales DESC;

-- 8. Effect of discount on profit
SELECT discount, COUNT(*) AS line_items, ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY discount
ORDER BY discount;