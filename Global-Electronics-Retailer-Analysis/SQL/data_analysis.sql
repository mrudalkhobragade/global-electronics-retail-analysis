-- Revenue and Profit KPI
SELECT
ROUND(SUM(total_revenue),2) AS total_revenue,
ROUND(SUM(total_profit),2) AS total_profit
FROM sales_analysis_view;

-- Top 10 Customers by revenue
SELECT
customer_name,
ROUND(SUM(total_revenue),2) AS revenue
FROM sales_analysis_view
GROUP BY customer_name
ORDER BY revenue DESC
LIMIT 10;

-- Top 10 Products by revenue
SELECT
product_name,
ROUND(SUM(total_revenue),2) AS revenue
FROM sales_analysis_view
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- Category Performance
SELECT
category,
ROUND(SUM(total_revenue),2) AS revenue,
ROUND(SUM(total_profit),2) AS profit
FROM sales_analysis_view
GROUP BY category
ORDER BY revenue DESC;

-- Country Performance
SELECT
country,
ROUND(SUM(total_revenue),2) AS revenue
FROM sales_analysis_view
GROUP BY country
ORDER BY revenue DESC;

-- Monthly Trend
SELECT
YEAR(order_date) AS sales_year,
MONTH(order_date) AS sales_month,
ROUND(SUM(total_revenue),2) AS monthly_revenue
FROM sales_analysis_view
GROUP BY sales_year, sales_month
ORDER BY sales_year, sales_month;

-- Delivery KPI
SELECT
ROUND(AVG(DATEDIFF(delivery_date, order_date)),2) AS avg_delivery_days
FROM sales_analysis_view
WHERE delivery_date IS NOT NULL;

-- Top 10 Products by Profit
SELECT
    product_name,
    ROUND(SUM(total_profit),2) AS profit
FROM sales_analysis_view
GROUP BY product_name
ORDER BY profit DESC
LIMIT 10;

-- Total quantity sold
SELECT round(SUM(quantity),2) AS total_quantity_sold
FROM fact_sales;

-- Total Orders
SELECT
    COUNT(DISTINCT order_number) AS total_orders
FROM fact_sales;

-- Using View
SELECT
    COUNT(DISTINCT order_number) AS total_orders
FROM sales_analysis_view;

--  Average Order values
SELECT
    ROUND(
        SUM(total_revenue) /
        COUNT(DISTINCT order_number),
    2) AS average_order_value
FROM sales_analysis_view;

-- Checking unknown customer records
SELECT
    customer_name,
    ROUND(SUM(total_revenue),2) AS revenue
FROM sales_analysis_view
GROUP BY customer_name
ORDER BY revenue DESC
LIMIT 10;

-- Checking Unknown country analysis
SELECT
    country,
    ROUND(SUM(total_revenue),2) AS revenue
FROM sales_analysis_view
GROUP BY country
ORDER BY revenue DESC;

-- Customer Lifetime Value (CLV)
SELECT
    customer_name,
    ROUND(SUM(total_revenue),2) AS customer_lifetime_value
FROM sales_analysis_view
GROUP BY customer_name
ORDER BY customer_lifetime_value DESC;

-- Delivery Performance
SELECT
    ROUND(
        AVG(
            DATEDIFF(delivery_date, order_date)
        ),
    2) AS avg_delivery_days
FROM sales_analysis_view
WHERE delivery_date IS NOT NULL;

-- Country Performance
SELECT
    country,
    ROUND(SUM(total_revenue),2) AS revenue,
    ROUND(SUM(total_profit),2) AS profit
FROM sales_analysis_view
GROUP BY country
ORDER BY revenue DESC;

-- Top 10 Brands by Revenue
SELECT
    brand,
    ROUND(SUM(total_revenue),2) AS revenue,
    ROUND(SUM(total_profit),2) AS profit
FROM sales_analysis_view
GROUP BY brand
ORDER BY revenue DESC;
