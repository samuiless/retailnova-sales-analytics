-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 15_binders_profitability_investigation.sql
-- Purpose: Investigate Binders profitability decline
-- Comparison: Q4 2016 vs Q4 2017
-- Database: PostgreSQL
-- ==================================================


-- 1. Binders sales and profitability performance

SELECT
    EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
    COUNT(*) AS order_lines,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(sales) / NULLIF(SUM(quantity), 0), 2
    ) AS avg_selling_price,
    ROUND(100.0 * AVG(discount), 2) AS avg_discount_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE discount >= 0.50)
        / NULLIF(COUNT(*), 0), 2
    ) AS high_discount_share_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE profit < 0)
        / NULLIF(COUNT(*), 0), 2
    ) AS loss_rate_pct,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct
FROM analytics.vw_sales
WHERE sub_category = 'Binders'
    AND EXTRACT(QUARTER FROM order_date) = 4
    AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
GROUP BY sales_year
ORDER BY sales_year;


-- 2. Revenue and profit change decomposition
-- Volume effect uses 2016 unit economics.
-- Unit economics effect uses 2017 volume.
-- Calculations use unrounded intermediate values.

WITH annual_performance AS (
    SELECT
        EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
        SUM(quantity) AS units,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        SUM(sales) / NULLIF(SUM(quantity), 0) AS asp,
        SUM(profit) / NULLIF(SUM(quantity), 0) AS profit_per_unit
    FROM analytics.vw_sales
    WHERE sub_category = 'Binders'
        AND EXTRACT(QUARTER FROM order_date) = 4
        AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
    GROUP BY sales_year
)
SELECT
    ROUND(a.revenue, 2) AS revenue_2016,
    ROUND(b.revenue, 2) AS revenue_2017,

    ROUND(
        (b.units - a.units) * a.asp, 2
    ) AS revenue_volume_effect,

    ROUND(
        (b.asp - a.asp) * b.units, 2
    ) AS asp_effect,

    ROUND(
        b.revenue - a.revenue, 2
    ) AS actual_revenue_change,

    ROUND(
        (b.units - a.units) * a.asp
        + (b.asp - a.asp) * b.units, 2
    ) AS calculated_revenue_change,

    ROUND(a.profit_per_unit, 2) AS profit_per_unit_2016,
    ROUND(b.profit_per_unit, 2) AS profit_per_unit_2017,

    ROUND(
        (b.units - a.units) * a.profit_per_unit, 2
    ) AS profit_volume_effect,

    ROUND(
        (b.profit_per_unit - a.profit_per_unit) * b.units, 2
    ) AS unit_profitability_effect,

    ROUND(
        b.profit - a.profit, 2
    ) AS actual_profit_change,

    ROUND(
        (b.units - a.units) * a.profit_per_unit
        + (b.profit_per_unit - a.profit_per_unit) * b.units, 2
    ) AS calculated_profit_change

FROM annual_performance AS a
CROSS JOIN annual_performance AS b
WHERE a.sales_year = 2016
    AND b.sales_year = 2017;


-- 3. Implied cost and unit economics
-- Implied cost = revenue minus recorded profit.
-- This is not independently verified accounting cost.

SELECT
    EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(sales - profit), 2) AS total_implied_cost,
    ROUND(
        SUM(sales) / NULLIF(SUM(quantity), 0), 2
    ) AS avg_selling_price,
    ROUND(
        SUM(sales - profit) / NULLIF(SUM(quantity), 0), 2
    ) AS implied_cost_per_unit,
    ROUND(
        SUM(profit) / NULLIF(SUM(quantity), 0), 2
    ) AS profit_per_unit
FROM analytics.vw_sales
WHERE sub_category = 'Binders'
    AND EXTRACT(QUARTER FROM order_date) = 4
    AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
GROUP BY sales_year
ORDER BY sales_year;


-- 4. Regional Binders profitability

SELECT
    region,
    EXTRACT(YEAR FROM order_date)::INTEGER AS sales_year,
    COUNT(*) AS order_lines,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(100.0 * AVG(discount), 2) AS avg_discount_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE discount >= 0.50)
        / NULLIF(COUNT(*), 0), 2
    ) AS high_discount_share_pct,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct
FROM analytics.vw_sales
WHERE sub_category = 'Binders'
    AND EXTRACT(QUARTER FROM order_date) = 4
    AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
GROUP BY region, sales_year
ORDER BY region, sales_year;


-- 5. Central region state-level investigation

WITH state_performance AS (
    SELECT
        state,
        COALESCE(SUM(sales) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ), 0) AS revenue_2016,
        COALESCE(SUM(sales) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ), 0) AS revenue_2017,
        COALESCE(SUM(profit) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ), 0) AS profit_2016,
        COALESCE(SUM(profit) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ), 0) AS profit_2017,
        AVG(discount) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ) AS discount_2016,
        AVG(discount) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ) AS discount_2017
    FROM analytics.vw_sales
    WHERE sub_category = 'Binders'
        AND region = 'Central'
        AND EXTRACT(QUARTER FROM order_date) = 4
        AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
    GROUP BY state
)
SELECT
    state,
    ROUND(revenue_2016, 2) AS revenue_2016,
    ROUND(revenue_2017, 2) AS revenue_2017,
    ROUND(profit_2016, 2) AS profit_2016,
    ROUND(profit_2017, 2) AS profit_2017,
    ROUND(100.0 * discount_2016, 2) AS avg_discount_2016,
    ROUND(100.0 * discount_2017, 2) AS avg_discount_2017,
    ROUND(
        100.0 * profit_2017 / NULLIF(revenue_2017, 0), 2
    ) AS margin_2017_pct,
    ROUND(profit_2017 - profit_2016, 2) AS profit_change
FROM state_performance
ORDER BY profit_change;


-- 6. Michigan customer concentration
-- Customer names are intentionally excluded.
-- No repeat purchase does not establish customer churn.

WITH customer_performance AS (
    SELECT
        customer_id,
        COALESCE(SUM(sales) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ), 0) AS revenue_2016,
        COALESCE(SUM(sales) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ), 0) AS revenue_2017,
        COUNT(DISTINCT order_id) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2016
        ) AS orders_2016,
        COUNT(DISTINCT order_id) FILTER (
            WHERE EXTRACT(YEAR FROM order_date) = 2017
        ) AS orders_2017
    FROM analytics.vw_sales
    WHERE sub_category = 'Binders'
        AND state = 'Michigan'
        AND EXTRACT(QUARTER FROM order_date) = 4
        AND EXTRACT(YEAR FROM order_date) IN (2016, 2017)
    GROUP BY customer_id
)
SELECT
    customer_id,
    ROUND(revenue_2016, 2) AS revenue_2016,
    ROUND(revenue_2017, 2) AS revenue_2017,
    orders_2016,
    orders_2017,
    ROUND(
        100.0 * revenue_2016
        / NULLIF(SUM(revenue_2016) OVER (), 0), 2
    ) AS revenue_share_2016_pct,
    ROUND(
        revenue_2017 - revenue_2016, 2
    ) AS revenue_change,
    CASE
        WHEN orders_2016 > 0 AND orders_2017 > 0
            THEN 'Repeat purchase'
        WHEN orders_2016 > 0 AND orders_2017 = 0
            THEN 'No repeat purchase'
        ELSE 'New to comparison period'
    END AS customer_status
FROM customer_performance
ORDER BY revenue_change;