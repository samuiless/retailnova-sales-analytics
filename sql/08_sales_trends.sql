-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 08_sales_trends.sql
-- Purpose: Analyze sales trends and seasonality
-- Database: PostgreSQL
-- ==================================================


-- 1. Annual sales performance

SELECT
    EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2)
        AS profit_margin_pct,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold
FROM analytics.vw_sales
GROUP BY sales_year
ORDER BY sales_year;


-- 2. Year-over-year revenue and profit growth

WITH annual_sales AS (
    SELECT
        EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM analytics.vw_sales
    GROUP BY sales_year
),
previous_year AS (
    SELECT
        *,
        LAG(revenue) OVER (ORDER BY sales_year) AS previous_revenue,
        LAG(profit) OVER (ORDER BY sales_year) AS previous_profit
    FROM annual_sales
)
SELECT
    sales_year,
    ROUND(revenue, 2) AS total_revenue,
    ROUND(profit, 2) AS total_profit,
    ROUND(
        100.0 * (revenue - previous_revenue)
        / NULLIF(previous_revenue, 0), 2
    ) AS revenue_yoy_pct,
    ROUND(
        100.0 * (profit - previous_profit)
        / NULLIF(previous_profit, 0), 2
    ) AS profit_yoy_pct
FROM previous_year
ORDER BY sales_year;


-- 3. Monthly sales performance

SELECT
    DATE_TRUNC('month', order_date)::DATE AS sales_month,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2)
        AS profit_margin_pct,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold
FROM analytics.vw_sales
GROUP BY sales_month
ORDER BY sales_month;


-- 4. Monthly seasonality

SELECT
    EXTRACT(MONTH FROM order_date)::INTEGER AS month_number,
    TO_CHAR(order_date, 'FMMonth') AS month_name,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(
        SUM(sales) / COUNT(DISTINCT EXTRACT(YEAR FROM order_date)),
        2
    ) AS average_monthly_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2)
        AS profit_margin_pct,
    COUNT(DISTINCT order_id) AS total_orders
FROM analytics.vw_sales
GROUP BY month_number, month_name
ORDER BY month_number;


-- 5. Quarterly sales performance

WITH quarterly_sales AS (
    SELECT
        EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
        EXTRACT(QUARTER FROM order_date)::INTEGER AS sales_quarter,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        COUNT(DISTINCT order_id) AS total_orders
    FROM analytics.vw_sales
    GROUP BY sales_year, sales_quarter
)
SELECT
    sales_year,
    sales_quarter,
    ROUND(revenue, 2) AS total_revenue,
    ROUND(profit, 2) AS total_profit,
    ROUND(100.0 * profit / NULLIF(revenue, 0), 2)
        AS profit_margin_pct,
    ROUND(
        100.0 * revenue
        / NULLIF(SUM(revenue) OVER (PARTITION BY sales_year), 0),
        2
    ) AS annual_revenue_share_pct,
    total_orders
FROM quarterly_sales
ORDER BY sales_year, sales_quarter;