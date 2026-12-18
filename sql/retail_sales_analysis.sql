
-- ==========================================
-- RETAIL SALES ANALYSIS
-- Database: PostgreSQL
-- Dataset: Sample Superstore
-- ==========================================


-- 1. Overall Business Performance
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity
FROM retail_sales;


-- 2. Category-wise Analysis
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;


-- 3. Region-wise Analysis
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;


-- 4. Monthly Sales and Profit
SELECT
    EXTRACT(MONTH FROM order_date) AS month_number,
    TO_CHAR(order_date, 'Month') AS month_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY
    EXTRACT(MONTH FROM order_date),
    TO_CHAR(order_date, 'Month')
ORDER BY month_number;


-- 5. Top 10 Products by Sales
SELECT
    product_name,
    SUM(sales) AS total_sales,
    SUM(quantity) AS total_quantity,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 6. Top 10 Most Profitable Products
SELECT
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;


-- 7. Top 10 Loss-Making Products
SELECT
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 10;


-- 8. Customer Segment Analysis
SELECT
    segment,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY segment
ORDER BY total_sales DESC;


-- 9. Shipping Mode Analysis
SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY ship_mode
ORDER BY total_sales DESC;


-- 10. Top 10 States by Sales
SELECT
    state,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;


-- 11. Average Order Value
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(sales)::NUMERIC / COUNT(DISTINCT order_id), 2
    ) AS average_order_value
FROM retail_sales;


-- 12. Profit Margin Analysis
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100, 2
    ) AS profit_margin_percentage
FROM retail_sales;


-- 13. Year-wise Sales and Profit
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM retail_sales
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year;


-- 14. Discount Impact Analysis
SELECT
    discount,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales
GROUP BY discount
ORDER BY discount;


-- 15. Category and Sub-Category Analysis
SELECT
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY category, sub_category
ORDER BY category, total_sales DESC;


-- 16. Top 10 Customers by Sales
SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;
