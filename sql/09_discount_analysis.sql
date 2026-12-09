-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 09_discount_analysis.sql
-- Purpose: Analyze discount levels and profitability
-- Database: PostgreSQL
-- ==================================================


-- 1. Overall discount band performance

WITH discount_analysis AS (
    SELECT
        *,
        CASE
            WHEN discount = 0 THEN '1. No discount'
            WHEN discount < 0.20 THEN '2. Low discount'
            WHEN discount < 0.30 THEN '3. Moderate discount'
            WHEN discount < 0.50 THEN '4. High discount'
            ELSE '5. Very high discount'
        END AS discount_band
    FROM analytics.vw_sales
)
SELECT
    discount_band,
    COUNT(*) AS order_lines,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    COUNT(*) FILTER (WHERE profit < 0) AS loss_making_lines,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE profit < 0)
        / COUNT(*), 2
    ) AS loss_rate_pct
FROM discount_analysis
GROUP BY discount_band
ORDER BY discount_band;


-- 2. Discount band performance by product category

WITH discount_analysis AS (
    SELECT
        *,
        CASE
            WHEN discount = 0 THEN '1. No discount'
            WHEN discount < 0.20 THEN '2. Low discount'
            WHEN discount < 0.30 THEN '3. Moderate discount'
            WHEN discount < 0.50 THEN '4. High discount'
            ELSE '5. Very high discount'
        END AS discount_band
    FROM analytics.vw_sales
)
SELECT
    category,
    discount_band,
    COUNT(*) AS order_lines,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    COUNT(*) FILTER (WHERE profit < 0) AS loss_making_lines,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE profit < 0)
        / COUNT(*), 2
    ) AS loss_rate_pct
FROM discount_analysis
GROUP BY category, discount_band
ORDER BY category, discount_band;