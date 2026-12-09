-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 10_product_analysis.sql
-- Purpose: Analyze product performance and profitability
-- Database: PostgreSQL
-- ==================================================


-- 1. Product category performance

SELECT
    category,
    COUNT(DISTINCT product_key) AS unique_products,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    ROUND(100.0 * AVG(discount), 2) AS avg_discount_pct
FROM analytics.vw_sales
GROUP BY category
ORDER BY total_profit DESC;


-- 2. Product subcategory performance and ranking

WITH subcategory_performance AS (
    SELECT
        category,
        sub_category,
        COUNT(DISTINCT product_key) AS unique_products,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(quantity) AS units_sold,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        AVG(discount) AS avg_discount
    FROM analytics.vw_sales
    GROUP BY category, sub_category
)
SELECT
    category,
    sub_category,
    unique_products,
    total_orders,
    units_sold,
    ROUND(revenue, 2) AS total_revenue,
    ROUND(profit, 2) AS total_profit,
    ROUND(
        100.0 * profit / NULLIF(revenue, 0), 2
    ) AS profit_margin_pct,
    ROUND(100.0 * avg_discount, 2) AS avg_discount_pct,
    ROUND(
        100.0 * revenue / NULLIF(SUM(revenue) OVER (), 0), 2
    ) AS revenue_share_pct,
    RANK() OVER (ORDER BY profit DESC) AS profit_rank
FROM subcategory_performance
ORDER BY profit_rank;


-- 3. Product profit concentration (Pareto analysis)

WITH product_profit AS (
    SELECT
        product_key,
        SUM(profit) AS total_profit
    FROM analytics.vw_sales
    GROUP BY product_key
),
ranked_products AS (
    SELECT
        product_key,
        total_profit,
        SUM(total_profit) OVER (
            ORDER BY total_profit DESC, product_key
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_profit,
        SUM(total_profit) OVER () AS total_positive_profit
    FROM product_profit
    WHERE total_profit > 0
),
pareto_summary AS (
    SELECT
        COUNT(*) AS profitable_products,
        COUNT(*) FILTER (
            WHERE cumulative_profit - total_profit
                < 0.80 * total_positive_profit
        ) AS products_generating_80_pct,
        MAX(total_positive_profit) AS total_positive_product_profit
    FROM ranked_products
)
SELECT
    profitable_products,
    products_generating_80_pct,
    ROUND(
        100.0 * products_generating_80_pct
        / NULLIF(profitable_products, 0), 2
    ) AS profitable_product_share_pct,
    ROUND(
        100.0 * products_generating_80_pct
        / NULLIF((SELECT COUNT(*) FROM product_profit), 0), 2
    ) AS overall_product_share_pct,
    ROUND(total_positive_product_profit, 2)
        AS total_positive_product_profit
FROM pareto_summary;


-- 4. Product profitability classification

WITH product_performance AS (
    SELECT
        product_key,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM analytics.vw_sales
    GROUP BY product_key
),
classified_products AS (
    SELECT
        *,
        CASE
            WHEN profit > 0 THEN 'Profitable'
            WHEN profit = 0 THEN 'Break-even'
            ELSE 'Loss-making'
        END AS profitability_status
    FROM product_performance
)
SELECT
    profitability_status,
    COUNT(*) AS product_count,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2
    ) AS product_share_pct,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(revenue), 0), 2
    ) AS profit_margin_pct,
    ROUND(AVG(profit), 2) AS avg_profit_per_product
FROM classified_products
GROUP BY profitability_status
ORDER BY SUM(profit) DESC;