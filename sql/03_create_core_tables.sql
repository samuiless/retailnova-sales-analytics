-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 03_create_core_tables.sql
-- Purpose: Create normalized relational tables
-- Database: PostgreSQL
-- ==================================================

BEGIN;

-- 1. Customers table
CREATE TABLE IF NOT EXISTS core.customers (
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT NOT NULL,
    segment TEXT NOT NULL
);

-- 2. Orders table
CREATE TABLE IF NOT EXISTS core.orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    order_date DATE NOT NULL,
    ship_date DATE NOT NULL,
    ship_mode TEXT NOT NULL,
    country TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    postal_code VARCHAR(5) NOT NULL,
    region TEXT NOT NULL,

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES core.customers(customer_id),

    CONSTRAINT chk_shipping_date
        CHECK (ship_date >= order_date)
);

-- 3. Products table
-- Surrogate key resolves inconsistent source Product IDs.
CREATE TABLE IF NOT EXISTS core.products (
    product_key INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id TEXT NOT NULL,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    sub_category TEXT NOT NULL,

    CONSTRAINT uq_product_identity
        UNIQUE (product_id, product_name)
);

-- 4. Order items table
CREATE TABLE IF NOT EXISTS core.order_items (
    row_id INTEGER PRIMARY KEY,
    order_id TEXT NOT NULL,
    product_key INTEGER NOT NULL,
    sales NUMERIC(14,4) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(5,4) NOT NULL,
    profit NUMERIC(14,4) NOT NULL,

    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id)
        REFERENCES core.orders(order_id),

    CONSTRAINT fk_items_product
        FOREIGN KEY (product_key)
        REFERENCES core.products(product_key),

    CONSTRAINT chk_items_sales
        CHECK (sales > 0),

    CONSTRAINT chk_items_quantity
        CHECK (quantity > 0),

    CONSTRAINT chk_items_discount
        CHECK (discount BETWEEN 0 AND 1)
);

COMMIT;