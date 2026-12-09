-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 12_customer_analysis.sql
-- Purpose: Analyze customer performance and retention
-- Database: PostgreSQL
-- ==================================================


-- 1. Customer segment performance

WITH segment_performance AS (
    SELECT
        segment,
        COUNT(DISTINCT customer_id) AS total_customers,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(quantity) AS units_sold,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        AVG(discount) AS avg_discount
    FROM analytics.vw_sales
    GROUP BY segment
)
SELECT
    segment,
    total_customers,
    total_orders,
    units_sold,
    ROUND(revenue, 2) AS total_revenue,
    ROUND(profit, 2) AS total_profit,
    ROUND(
        100.0 * profit / NULLIF(revenue, 0), 2
    ) AS profit_margin_pct,
    ROUND(
        revenue / NULLIF(total_orders, 0), 2
    ) AS average_order_value,
    ROUND(
        revenue / NULLIF(total_customers, 0), 2
    ) AS revenue_per_customer,
    ROUND(
        profit / NULLIF(total_customers, 0), 2
    ) AS profit_per_customer,
    ROUND(
        total_orders::NUMERIC / NULLIF(total_customers, 0), 2
    ) AS orders_per_customer,
    ROUND(100.0 * avg_discount, 2) AS avg_discount_pct
FROM segment_performance
ORDER BY revenue DESC;


-- 2. Repeat purchasing behavior by customer segment

WITH customer_performance AS (
    SELECT
        segment,
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM analytics.vw_sales
    GROUP BY segment, customer_id
)
SELECT
    segment,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE total_orders = 1
    ) AS single_purchase_customers,
    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE total_orders > 1)
        / NULLIF(COUNT(*), 0), 2
    ) AS repeat_customer_rate_pct,
    ROUND(AVG(total_orders), 2) AS avg_orders_per_customer,
    ROUND(
        SUM(revenue) FILTER (WHERE total_orders > 1), 2
    ) AS repeat_customer_revenue,
    ROUND(
        SUM(profit) FILTER (WHERE total_orders > 1), 2
    ) AS repeat_customer_profit
FROM customer_performance
GROUP BY segment
ORDER BY repeat_customer_rate_pct DESC;


-- 3. Annual customer retention

WITH customer_years AS (
    SELECT DISTINCT
        customer_id,
        EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year
    FROM analytics.vw_sales
),
retention_summary AS (
    SELECT
        base.sales_year AS base_year,
        base.sales_year + 1 AS retention_year,
        COUNT(*) AS base_year_customers,
        COUNT(next.customer_id) AS retained_customers
    FROM customer_years AS base
    LEFT JOIN customer_years AS next
        ON base.customer_id = next.customer_id
        AND next.sales_year = base.sales_year + 1
    WHERE base.sales_year < (
        SELECT MAX(sales_year)
        FROM customer_years
    )
    GROUP BY base.sales_year
)
SELECT
    base_year,
    retention_year,
    base_year_customers,
    retained_customers,
    base_year_customers - retained_customers
        AS non_returning_customers,
    ROUND(
        100.0 * retained_customers
        / NULLIF(base_year_customers, 0), 2
    ) AS retention_rate_pct,
    ROUND(
        100.0 * (base_year_customers - retained_customers)
        / NULLIF(base_year_customers, 0), 2
    ) AS non_returning_rate_pct
FROM retention_summary
ORDER BY base_year;