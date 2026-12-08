-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 06_validate_data.sql
-- Purpose: Validate data quality and financial integrity
-- Database: PostgreSQL
-- ==================================================

-- 1. Table population validation
SELECT 'staging.sales' AS table_name, COUNT(*) AS total_records
FROM staging.sales

UNION ALL

SELECT 'core.customers', COUNT(*)
FROM core.customers

UNION ALL

SELECT 'core.orders', COUNT(*)
FROM core.orders

UNION ALL

SELECT 'core.products', COUNT(*)
FROM core.products

UNION ALL

SELECT 'core.order_items', COUNT(*)
FROM core.order_items

UNION ALL

SELECT 'analytics.vw_sales', COUNT(*)
FROM analytics.vw_sales;


-- 2. Financial reconciliation
SELECT
    'Staging' AS data_source,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity
FROM staging.sales

UNION ALL

SELECT
    'Core',
    SUM(sales),
    SUM(profit),
    SUM(quantity)
FROM core.order_items

UNION ALL

SELECT
    'Analytics',
    SUM(sales),
    SUM(profit),
    SUM(quantity)
FROM analytics.vw_sales;


-- 3. Transaction-level reconciliation
SELECT
    COUNT(*) AS row_level_discrepancies
FROM staging.sales AS s
FULL OUTER JOIN core.order_items AS i
    ON s.row_id = i.row_id
WHERE
    s.row_id IS NULL
    OR i.row_id IS NULL
    OR s.order_id IS DISTINCT FROM i.order_id
    OR s.sales IS DISTINCT FROM i.sales
    OR s.profit IS DISTINCT FROM i.profit
    OR s.quantity IS DISTINCT FROM i.quantity
    OR s.discount IS DISTINCT FROM i.discount;


-- 4. Referential integrity validation
SELECT
    'Orders without customers' AS validation_check,
    COUNT(*) AS orphan_records
FROM core.orders AS o
LEFT JOIN core.customers AS c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL

UNION ALL

SELECT
    'Order items without orders',
    COUNT(*)
FROM core.order_items AS i
LEFT JOIN core.orders AS o
    ON i.order_id = o.order_id
WHERE o.order_id IS NULL

UNION ALL

SELECT
    'Order items without products',
    COUNT(*)
FROM core.order_items AS i
LEFT JOIN core.products AS p
    ON i.product_key = p.product_key
WHERE p.product_key IS NULL;


-- 5. Analytics layer data quality
SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(DISTINCT row_id) AS duplicate_row_ids,

    COUNT(*) FILTER (
        WHERE sales <= 0
    ) AS invalid_sales,

    COUNT(*) FILTER (
        WHERE quantity <= 0
    ) AS invalid_quantities,

    COUNT(*) FILTER (
        WHERE discount NOT BETWEEN 0 AND 1
    ) AS invalid_discounts,

    COUNT(*) FILTER (
        WHERE shipping_days < 0
    ) AS invalid_shipping_days,

    COUNT(*) FILTER (
        WHERE postal_code IS NULL
           OR postal_code !~ '^[0-9]{5}$'
    ) AS invalid_postal_codes

FROM analytics.vw_sales;