-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 14_q4_profitability_investigation.sql
-- Purpose: Investigate Q4 2017 profitability decline
-- Comparison: Q4 2016 vs Q4 2017
-- Database: PostgreSQL
-- ==================================================


-- 1. Q4 revenue, profitability and discount exposure

SELECT
    EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
    COUNT(*) AS total_order_lines,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100.0 * AVG(discount), 2) AS avg_discount_pct,
    COUNT(*) FILTER (
        WHERE discount >= 0.50
    ) AS high_discount_lines,
    COUNT(*) FILTER (
        WHERE profit < 0
    ) AS loss_making_lines,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE profit < 0)
        / NULLIF(COUNT(*), 0), 2
    ) AS loss_rate_pct,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct
FROM analytics.vw_sales
WHERE EXTRACT(QUARTER FROM order_date) = 4
    AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
GROUP BY sales_year
ORDER BY sales_year;


-- 2. Q4 discount band profitability

WITH discount_analysis AS (
    SELECT
        EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
        sales,
        profit,
        CASE
            WHEN discount = 0 THEN '1. No discount'
            WHEN discount < 0.20 THEN '2. Low discount'
            WHEN discount < 0.30 THEN '3. Moderate discount'
            WHEN discount < 0.50 THEN '4. High discount'
            ELSE '5. Very high discount'
        END AS discount_band
    FROM analytics.vw_sales
    WHERE EXTRACT(QUARTER FROM order_date) = 4
        AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
)
SELECT
    sales_year,
    discount_band,
    COUNT(*) AS order_lines,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE profit < 0)
        / NULLIF(COUNT(*), 0), 2
    ) AS loss_rate_pct
FROM discount_analysis
GROUP BY sales_year, discount_band
ORDER BY sales_year, discount_band;


-- 3. Category contribution to Q4 profit change

WITH category_performance AS (
    SELECT
        category,
        SUM(sales) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ) AS revenue_2016,
        SUM(sales) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ) AS revenue_2017,
        SUM(profit) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ) AS profit_2016,
        SUM(profit) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ) AS profit_2017
    FROM analytics.vw_sales
    WHERE EXTRACT(QUARTER FROM order_date) = 4
        AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
    GROUP BY category
)
SELECT
    category,
    ROUND(revenue_2016, 2) AS revenue_2016,
    ROUND(revenue_2017, 2) AS revenue_2017,
    ROUND(profit_2016, 2) AS profit_2016,
    ROUND(profit_2017, 2) AS profit_2017,
    ROUND(
        100.0 * profit_2016 / NULLIF(revenue_2016, 0), 2
    ) AS margin_2016_pct,
    ROUND(
        100.0 * profit_2017 / NULLIF(revenue_2017, 0), 2
    ) AS margin_2017_pct,
    ROUND(
        COALESCE(profit_2017, 0)
        - COALESCE(profit_2016, 0), 2
    ) AS profit_change
FROM category_performance
ORDER BY profit_change;


-- 4. Office Supplies subcategory contribution

WITH subcategory_performance AS (
    SELECT
        sub_category,
        SUM(sales) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ) AS revenue_2016,
        SUM(sales) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ) AS revenue_2017,
        SUM(profit) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ) AS profit_2016,
        SUM(profit) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ) AS profit_2017
    FROM analytics.vw_sales
    WHERE category = 'Office Supplies'
        AND EXTRACT(QUARTER FROM order_date) = 4
        AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
    GROUP BY sub_category
)
SELECT
    sub_category,
    ROUND(revenue_2016, 2) AS revenue_2016,
    ROUND(revenue_2017, 2) AS revenue_2017,
    ROUND(profit_2016, 2) AS profit_2016,
    ROUND(profit_2017, 2) AS profit_2017,
    ROUND(
        100.0 * profit_2016 / NULLIF(revenue_2016, 0), 2
    ) AS margin_2016_pct,
    ROUND(
        100.0 * profit_2017 / NULLIF(revenue_2017, 0), 2
    ) AS margin_2017_pct,
    ROUND(
        COALESCE(profit_2017, 0)
        - COALESCE(profit_2016, 0), 2
    ) AS profit_change
FROM subcategory_performance
ORDER BY profit_change;