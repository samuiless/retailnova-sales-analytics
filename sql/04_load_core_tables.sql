-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 04_load_core_tables.sql
-- Purpose: Populate normalized core tables
-- Database: PostgreSQL
-- Prerequisite: Staging data imported and core tables empty
-- ==================================================

BEGIN;

-- 1. Load unique customers
INSERT INTO core.customers (
    customer_id,
    customer_name,
    segment
)
SELECT DISTINCT
    customer_id,
    customer_name,
    segment
FROM staging.sales;


-- 2. Load unique orders
INSERT INTO core.orders (
    order_id,
    customer_id,
    order_date,
    ship_date,
    ship_mode,
    country,
    city,
    state,
    postal_code,
    region
)
SELECT DISTINCT
    order_id,
    customer_id,
    order_date,
    ship_date,
    ship_mode,
    country,
    city,
    state,
    postal_code,
    region
FROM staging.sales;


-- 3. Load unique product records
-- Preserve conflicting source Product IDs.
-- PostgreSQL generates surrogate product keys.
INSERT INTO core.products (
    product_id,
    product_name,
    category,
    sub_category
)
SELECT DISTINCT
    product_id,
    product_name,
    category,
    sub_category
FROM staging.sales
ORDER BY product_id, product_name;


-- 4. Load individual order lines
-- Resolve surrogate product keys using ID and name.
INSERT INTO core.order_items (
    row_id,
    order_id,
    product_key,
    sales,
    quantity,
    discount,
    profit
)
SELECT
    s.row_id,
    s.order_id,
    p.product_key,
    s.sales,
    s.quantity,
    s.discount,
    s.profit
FROM staging.sales AS s
INNER JOIN core.products AS p
    ON s.product_id = p.product_id
    AND s.product_name = p.product_name;

COMMIT;