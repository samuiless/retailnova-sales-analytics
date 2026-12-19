
# RetailNova | Retail Sales Analytics & Business Intelligence

![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/pandas-150458?style=flat-square&logo=pandas&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-334155?style=flat-square)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat-square&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-0D9488?style=flat-square)
![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white)

An end-to-end retail analytics project integrating Python-based data
preparation, PostgreSQL data modeling, SQL business analysis and
interactive Power BI reporting.

The project investigates sales performance, profitability, discount
effectiveness, customer behavior, geographic performance and
operational efficiency across a four-year retail dataset.

---

![RetailNova Executive Overview](powerbi/screenshots/01_executive_overview.png)

*Executive sales and profitability dashboard, 2014–2017.*

## Executive Summary

| Business Metric | Result |
|---|---:|
| Total Revenue | $2,297,200.86 |
| Total Profit | $286,397.02 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Unique Customers | 793 |
| Product Records | 1,894 |
| Average Order Value | $458.61 |
| Reporting Period | 2014–2017 |

The analysis demonstrates that revenue growth alone does not
necessarily translate into improved profitability.

Discount intensity, product performance, geographic differences
and operational inefficiencies were identified as important areas
for further investigation.

## Business Objectives

RetailNova addresses six core business questions:

1. How are revenue and profitability changing over time?
2. Which products and categories contribute most to profit?
3. How are discounts associated with profitability?
4. Which geographic markets are profitable or loss-making?
5. How do customer segments differ in value and retention?
6. How effectively are orders dispatched against defined targets?

## Key Business Findings

### 1. Revenue Growth Can Conceal Profitability Decline

In Q4 2017, compared with Q4 2016:

- Revenue increased by approximately 18.62%.
- Profit decreased by approximately 28.03%.
- Profit margin declined from 16.15% to 9.80%.

Further analysis identified Binders as the largest contributor
to the quarterly profit decline.

### 2. Excessive Discounts Are Associated with Losses

Transactions discounted by at least 30% generated approximately
$135,376 in net losses.

All 922 order lines with discounts of 50% or greater were
loss-making in the observed dataset.

These findings suggest reviewing discount profitability and
introducing margin-based pricing controls.

### 3. Product Profitability Is Highly Concentrated

| Product Classification | Products |
|---|---:|
| Profitable | 1,584 |
| Loss-making | 304 |
| Break-even | 6 |
| Total | 1,894 |

Only 347 products, representing 18.32% of all product records,
generated at least 80% of positive product profit.

Loss-making products offset approximately 21.21% of positive
product profit.

### 4. Geographic Performance Varies Significantly

39 of 49 geographic markets were profitable.

The Central region recorded the highest average discount
and the lowest regional profit margin.

Texas was the largest loss-making state, with approximately
$25,729 in net losses.

### 5. Customer Retention Improved

Annual customer retention increased from 73.45% in 2015
to 87.46% in 2017.

The four-year repeat purchase rate was 98.49%.

Home Office customers generated the highest average profit
per customer.

### 6. Dispatch Compliance Presents Improvement Opportunities

- Average dispatch duration: 3.96 days.
- Orders within illustrative targets: 3,380.
- Orders exceeding illustrative targets: 1,629.
- Overall dispatch compliance: 67.48%.

Standard Class accounted for approximately 55.49% of all
dispatch exceptions.

The dispatch targets are project-defined assumptions,
not verified contractual service-level agreements.

## Strategic Recommendations

| Business Area | Recommendation |
|---|---|
| Pricing | Introduce margin-based discount controls |
| Products | Review persistently loss-making products |
| Profitability | Track profit growth alongside revenue growth |
| Geography | Investigate high-discount, low-margin markets |
| Customers | Develop segment-specific retention strategies |
| Operations | Prioritize high-volume dispatch exceptions |

These recommendations are exploratory and should be validated
against additional business information before implementation.

---

## Technical Architecture

```mermaid
flowchart TD
    A[Raw Superstore CSV] --> B[Python Data Cleaning]
    B --> C[Validated CSV]
    C --> D[PostgreSQL Staging Schema]
    D --> E[Normalized Core Schema]
    E --> F[Analytics Views]
    F --> G[SQL Business Analysis]
    E --> H[Power BI Semantic Model]
    H --> I[DAX Measures]
    I --> J[Interactive Power BI Reports]
    I --> K[Automated DAX Documentation]
```

## Technology Stack

| Technology | Application |
|---|---|
| Python | Reusable data preparation and documentation automation |
| pandas | Data transformation, validation and reconciliation |
| PostgreSQL | Relational storage, constraints and analytical views |
| SQL | ETL, business analysis and diagnostic investigations |
| Power BI | Interactive reporting and semantic modeling |
| DAX | KPI calculations, time intelligence and profitability metrics |
| Git | Version control and development history |
| Markdown | Technical and business documentation |

## Project Scope

| Deliverable | Quantity |
|---|---:|
| Source Order Lines | 9,994 |
| SQL Scripts | 15 |
| Analytical SQL Queries | 31 |
| Python Scripts | 4 |
| Power BI Model Tables | 5 |
| DAX Measures | 63 |
| DAX Display Folders | 13 |
| Calculated Columns | 4 |
| Calculated Tables | 1 |
| Power BI Report Pages | 6 |

## Data Preparation

The Python pipeline performs:

- Source dataset ingestion.
- Date standardization.
- Shipping duration calculation.
- Postal code normalization.
- Missing value and duplicate checks.
- Financial validation.
- Cleaned dataset export.
- Independent financial reconciliation.

See [Data Cleaning Documentation](docs/data_cleaning.md).

## PostgreSQL Database Architecture

The database implements three layers:

- **Staging:** Cleaned source data ingestion.
- **Core:** Normalized relational entities and integrity constraints.
- **Analytics:** Reusable analytical views.

A surrogate product key resolves ambiguous source product
identifiers while retaining the original identifiers for
traceability.

The deployment was tested successfully using a separate,
empty PostgreSQL database.

See [Database Architecture](docs/database_architecture.md).

## Power BI Semantic Model

![RetailNova Semantic Model](powerbi/model/semantic_model.png)

The semantic model contains five tables connected through
four active one-to-many relationships.

Single-direction filtering is used throughout the model.

The model supports financial analysis, product profitability,
customer retention, geographic performance and operational KPIs.

### Report Pages

| Page | Analytical Focus |
|---|---|
| Executive Overview | Business-wide KPIs and performance |
| Sales & Seasonality | Revenue growth and time-series trends |
| Product & Profitability | Product losses, margins and concentration |
| Geographic Performance | Regional and state-level profitability |
| Customer Analytics | Customer value, repeat purchasing and retention |
| Shipping & Operations | Dispatch duration and target compliance |

### Dashboard Gallery

#### Sales & Seasonality
![Sales and Seasonality](powerbi/screenshots/02_sales_seasonality.png)

#### Product & Profitability
![Product and Profitability](powerbi/screenshots/03_product_profitability.png)

#### Geographic Performance
![Geographic Performance](powerbi/screenshots/04_geographic_performance.png)

#### Customer Analytics
![Customer Analytics](powerbi/screenshots/05_customer_analytics.png)

#### Shipping & Operations
![Shipping and Operations](powerbi/screenshots/06_shipping_operations.png)

### DAX Development

All 63 measures are organized into 13 display folders.

Two reusable Python utilities generate technical Markdown
documentation from exported Power BI metadata.

- [DAX Measure Catalog](docs/dax_measure_catalog.md)
- [Calculated Objects](docs/dax_calculated_objects.md)
- [Power BI Implementation](docs/powerbi_implementation.md)

## Data Quality and Validation

| Validation Area | Result |
|---|---|
| Missing source values | 0 |
| Duplicate Row IDs | 0 |
| Negative shipping durations | 0 |
| Postal code standardization | Passed |
| Database referential integrity | Passed |
| Financial reconciliation | Passed |
| SQL and Power BI KPI reconciliation | Passed |
| Exported DAX measure validity | 63/63 |
| Calculated object metadata validation | Passed |

## Repository Structure

```text
retailnova-sales-analytics/
├── docs/
│   ├── business_analysis.md
│   ├── data_cleaning.md
│   ├── data_source.md
│   ├── database_architecture.md
│   ├── dax_calculated_objects.md
│   ├── dax_measure_catalog.md
│   ├── powerbi_implementation.md
│   └── reproducibility.md
├── powerbi/
│   ├── model/
│   └── themes/
├── sql/
├── src/
│   ├── clean_data.py
│   ├── explore.py
│   ├── generate_calculated_objects.py
│   └── generate_dax_catalog.py
├── .gitignore
├── requirements.txt
└── README.md
```

## Installation and Reproducibility

To reproduce the analytical pipeline:

1. Obtain the source dataset from Kaggle.
2. Configure the Python virtual environment.
3. Execute the data cleaning pipeline.
4. Create and populate the PostgreSQL database.
5. Execute the analytical SQL scripts.
6. Reconstruct the Power BI semantic model and reports.

Detailed setup instructions and expected validation results
are available in the
[Installation and Reproducibility Guide](docs/reproducibility.md).

## Project Documentation

| Document | Description |
|---|---|
| [Business Analysis](docs/business_analysis.md) | Findings and strategic recommendations |
| [Data Cleaning](docs/data_cleaning.md) | Transformation and validation methodology |
| [Data Source](docs/data_source.md) | Dataset attribution and licensing |
| [Database Architecture](docs/database_architecture.md) | Relational modeling and ETL |
| [DAX Measure Catalog](docs/dax_measure_catalog.md) | All 63 DAX measures |
| [Calculated Objects](docs/dax_calculated_objects.md) | Calculated table and column definitions |
| [Power BI Implementation](docs/powerbi_implementation.md) | Semantic model and reporting |
| [Reproducibility](docs/reproducibility.md) | Installation and execution instructions |

## Dataset Attribution

The project uses the Superstore Dataset available on Kaggle,
uploaded by Vivek Chowdhury (vivek468) and attributed to
Tableau Sample Superstore.

Dataset source:
https://www.kaggle.com/datasets/vivek468/superstore-dataset-final

The dataset's redistribution permissions have not been
independently confirmed. Original and processed datasets,
along with Power BI files containing imported records,
are therefore excluded from this repository.

RetailNova is an independent educational portfolio project
based on a fictitious retail business.

## Limitations

- Findings describe an educational retail dataset.
- Observed discount relationships do not establish causality.
- Product identifiers are resolved using available source fields.
- PostgreSQL CSV ingestion remains a manual step.
- Power BI report reconstruction requires manual configuration.
- The complete written reproduction procedure has not yet been
  retested against a fresh repository clone.
- Shipping targets are illustrative business assumptions.

## Author

**Sami Habahbeh**

Computer Science | Data Analytics | Business Intelligence

An independent portfolio project demonstrating practical
experience in data preparation, SQL analytics, relational
modeling, business intelligence and analytical communication.
