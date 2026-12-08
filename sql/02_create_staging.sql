-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 02_create_staging.sql
-- Purpose: Create the staging sales table
-- Database: PostgreSQL
-- ==================================================

BEGIN;

CREATE TABLE IF NOT EXISTS staging.sales (
    row_id INTEGER,
    order_id TEXT,
    order_date DATE,
    ship_date DATE,
    ship_mode TEXT,
    customer_id TEXT,
    customer_name TEXT,
    segment TEXT,
    country TEXT,
    city TEXT,
    state TEXT,
    postal_code VARCHAR(5),
    region TEXT,
    product_id TEXT,
    category TEXT,
    sub_category TEXT,
    product_name TEXT,
    sales NUMERIC(14,4),
    quantity INTEGER,
    discount NUMERIC(5,4),
    profit NUMERIC(14,4),
    shipping_days INTEGER
);

COMMIT;