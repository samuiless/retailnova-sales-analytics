-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 11_geographic_analysis.sql
-- Purpose: Analyze regional and state performance
-- Database: PostgreSQL
-- ==================================================


-- 1. Regional sales and profitability performance

WITH regional_performance AS (
    SELECT
        region,
        COUNT(DISTINCT state) AS total_states,
        COUNT(DISTINCT customer_id) AS total_customers,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(quantity) AS units_sold,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        AVG(discount) AS avg_discount
    FROM analytics.vw_sales
    GROUP BY region
)
SELECT
    region,
    total_states,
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
    ROUND(100.0 * avg_discount, 2) AS avg_discount_pct,
    ROUND(
        100.0 * revenue / NULLIF(SUM(revenue) OVER (), 0),
        2
    ) AS revenue_share_pct,
    RANK() OVER (ORDER BY profit DESC) AS profit_rank
FROM regional_performance
ORDER BY profit_rank;


-- 2. State-level performance and profitability ranking

WITH state_performance AS (
    SELECT
        region,
        state,
        COUNT(DISTINCT customer_id) AS total_customers,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(quantity) AS units_sold,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        AVG(discount) AS avg_discount,
        COUNT(*) AS order_lines,
        COUNT(*) FILTER (
            WHERE profit < 0
        ) AS loss_making_lines
    FROM analytics.vw_sales
    GROUP BY region, state
)
SELECT
    region,
    state,
    total_customers,
    total_orders,
    units_sold,
    ROUND(revenue, 2) AS total_revenue,
    ROUND(profit, 2) AS total_profit,
    ROUND(
        100.0 * profit / NULLIF(revenue, 0), 2
    ) AS profit_margin_pct,
    ROUND(100.0 * avg_discount, 2) AS avg_discount_pct,
    ROUND(
        100.0 * loss_making_lines / NULLIF(order_lines, 0),
        2
    ) AS loss_rate_pct,
    RANK() OVER (ORDER BY profit DESC) AS profit_rank
FROM state_performance
ORDER BY profit_rank;