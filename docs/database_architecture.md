# RetailNova — Database Architecture

## Overview

The RetailNova project uses PostgreSQL to implement a
three-layer sales analytics architecture.

The architecture separates data ingestion, relational
storage and business reporting.

## Database Layers

| Schema | Purpose |
|---|---|
| staging | Stores cleaned source data |
| core | Stores normalized relational entities |
| analytics | Provides reusable reporting views |

## Relational Data Model

| Table | Granularity | Records |
|---|---|---:|
| staging.sales | One row per order line | 9,994 |
| core.customers | One row per customer | 793 |
| core.orders | One row per order | 5,009 |
| core.products | One row per product identity combination | 1,894 |
| core.order_items | One row per order line | 9,994 |
| analytics.vw_sales | One row per order line | 9,994 |

## Entity Relationships

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in
```

## Product Identity Resolution

Data profiling identified 1,862 distinct source Product IDs.

Of these, 32 were associated with two different product names.

A surrogate primary key was introduced to preserve all
1,894 distinct product identity combinations.

A composite uniqueness constraint on product_id and
product_name prevents duplicate product identity combinations.

The source Product ID is retained for traceability.

## Database Integrity

The core schema implements:

- Primary keys
- Foreign keys
- Unique constraints
- NOT NULL constraints
- Business validation checks

Negative profit values are preserved because they represent
legitimate loss-making transactions.

## Database Deployment

The following SQL scripts are executed in order:

1. sql/01_create_schemas.sql
2. sql/02_create_staging.sql
3. Import the cleaned CSV into staging.sales.
4. sql/03_create_core_tables.sql
5. sql/04_load_core_tables.sql
6. sql/05_create_analytics_views.sql
7. sql/06_validate_data.sql

The CSV import is performed manually through pgAdmin.

Core tables must be empty before running the loading script.

## Reproducibility Testing

A separate database named retailnova_test was created
to validate deployment from an empty environment.

All database deployment stages completed successfully.

| Validation | Result |
|---|---|
| Table population | Passed |
| Financial reconciliation | Passed |
| Row-level reconciliation | Passed |
| Referential integrity | Passed |
| Analytics data quality | Passed |

## Reconciled Financial Totals

| Metric | Value |
|---|---:|
| Order lines | 9,994 |
| Distinct orders | 5,009 |
| Customers | 793 |
| Product records | 1,894 |
| Total revenue | 2,297,200.8603 |
| Total profit | 286,397.0217 |
| Total quantity | 37,873 |

## Known Limitations

- Product identity inconsistencies cannot be conclusively
  resolved without an authoritative product master.
- CSV ingestion currently requires a manual import.
- The validation checks do not establish the accuracy
  of the original source data.
- Dataset redistribution permissions remain unverified.