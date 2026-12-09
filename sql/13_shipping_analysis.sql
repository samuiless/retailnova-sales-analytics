-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 13_shipping_analysis.sql
-- Purpose: Analyze shipping performance and efficiency
-- Database: PostgreSQL
-- ==================================================


-- 1. Shipping mode performance

WITH order_shipping AS (
    SELECT
        order_id,
        ship_mode,
        MAX(shipping_days) AS shipping_days,
        SUM(quantity) AS units_sold,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM analytics.vw_sales
    GROUP BY order_id, ship_mode
)
SELECT
    ship_mode,
    COUNT(*) AS total_orders,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2
    ) AS order_share_pct,
    ROUND(AVG(shipping_days), 2) AS avg_shipping_days,
    MIN(shipping_days) AS min_shipping_days,
    MAX(shipping_days) AS max_shipping_days,
    SUM(units_sold) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(revenue), 0), 2
    ) AS profit_margin_pct,
    ROUND(AVG(revenue), 2) AS average_order_value
FROM order_shipping
GROUP BY ship_mode
ORDER BY avg_shipping_days;


-- 2. Shipping target compliance
-- Targets are analytical assumptions, not confirmed SLAs.

WITH order_shipping AS (
    SELECT
        order_id,
        ship_mode,
        MAX(shipping_days) AS shipping_days,
        CASE
            WHEN ship_mode = 'Same Day' THEN 0
            WHEN ship_mode = 'First Class' THEN 2
            WHEN ship_mode = 'Second Class' THEN 3
            WHEN ship_mode = 'Standard Class' THEN 5
        END AS target_shipping_days
    FROM analytics.vw_sales
    GROUP BY order_id, ship_mode
)
SELECT
    ship_mode,
    target_shipping_days,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE shipping_days <= target_shipping_days
    ) AS within_target_orders,
    COUNT(*) FILTER (
        WHERE shipping_days > target_shipping_days
    ) AS exceeding_target_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE shipping_days <= target_shipping_days
        ) / NULLIF(COUNT(*), 0), 2
    ) AS target_compliance_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE shipping_days > target_shipping_days
        ) / NULLIF(COUNT(*), 0), 2
    ) AS exception_rate_pct,
    ROUND(
        AVG(shipping_days - target_shipping_days)
        FILTER (WHERE shipping_days > target_shipping_days),
        2
    ) AS avg_excess_days
FROM order_shipping
GROUP BY ship_mode, target_shipping_days
ORDER BY target_shipping_days;


-- 3. Seasonal shipping performance

WITH order_shipping AS (
    SELECT
        order_id,
        order_date,
        ship_mode,
        MAX(shipping_days) AS shipping_days,
        CASE
            WHEN ship_mode = 'Same Day' THEN 0
            WHEN ship_mode = 'First Class' THEN 2
            WHEN ship_mode = 'Second Class' THEN 3
            WHEN ship_mode = 'Standard Class' THEN 5
        END AS target_shipping_days
    FROM analytics.vw_sales
    GROUP BY order_id, order_date, ship_mode
)
SELECT
    EXTRACT(MONTH FROM order_date)::INTEGER AS month_number,
    TO_CHAR(order_date, 'FMMonth') AS month_name,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*)::NUMERIC /
        COUNT(DISTINCT EXTRACT(YEAR FROM order_date)), 2
    ) AS avg_monthly_orders,
    ROUND(AVG(shipping_days), 2) AS avg_shipping_days,
    COUNT(*) FILTER (
        WHERE shipping_days > target_shipping_days
    ) AS exceeding_target_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE shipping_days > target_shipping_days
        ) / NULLIF(COUNT(*), 0), 2
    ) AS exception_rate_pct
FROM order_shipping
GROUP BY month_number, month_name
ORDER BY month_number;


-- 4. Monthly demand and shipping performance correlation
-- Pearson correlation measures linear association,
-- not causation.

WITH order_shipping AS (
    SELECT
        order_id,
        order_date,
        ship_mode,
        MAX(shipping_days) AS shipping_days,
        CASE
            WHEN ship_mode = 'Same Day' THEN 0
            WHEN ship_mode = 'First Class' THEN 2
            WHEN ship_mode = 'Second Class' THEN 3
            WHEN ship_mode = 'Standard Class' THEN 5
        END AS target_shipping_days
    FROM analytics.vw_sales
    GROUP BY order_id, order_date, ship_mode
),
monthly_performance AS (
    SELECT
        DATE_TRUNC('month', order_date)::DATE AS sales_month,
        COUNT(*) AS total_orders,
        AVG(shipping_days) AS avg_shipping_days,
        100.0 * COUNT(*) FILTER (
            WHERE shipping_days > target_shipping_days
        ) / NULLIF(COUNT(*), 0) AS exception_rate_pct
    FROM order_shipping
    GROUP BY sales_month
)
SELECT
    COUNT(*) AS months_analyzed,
    ROUND(
        CORR(total_orders, avg_shipping_days)::NUMERIC, 4
    ) AS volume_shipping_correlation,
    ROUND(
        CORR(total_orders, exception_rate_pct)::NUMERIC, 4
    ) AS volume_exception_correlation
FROM monthly_performance;