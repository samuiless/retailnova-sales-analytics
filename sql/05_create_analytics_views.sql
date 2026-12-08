-- ==================================================
-- Project: RetailNova Sales Analytics
-- File: 05_create_analytics_views.sql
-- Purpose: Create the unified sales analytics view
-- Database: PostgreSQL
-- ==================================================

BEGIN;

CREATE OR REPLACE VIEW analytics.vw_sales AS

SELECT
    i.row_id,
    o.order_id,
    o.order_date,
    o.ship_date,
    o.ship_mode,

    c.customer_id,
    c.customer_name,
    c.segment,

    o.country,
    o.city,
    o.state,
    o.postal_code,
    o.region,

    p.product_key,
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category,

    i.sales,
    i.quantity,
    i.discount,
    i.profit,

    o.ship_date - o.order_date AS shipping_days

FROM core.order_items AS i

INNER JOIN core.orders AS o
    ON i.order_id = o.order_id

INNER JOIN core.customers AS c
    ON o.customer_id = c.customer_id

INNER JOIN core.products AS p
    ON i.product_key = p.product_key;

COMMIT;