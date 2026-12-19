
# RetailNova — Installation and Reproducibility Guide

## 1. Overview

This guide documents the process of reproducing the RetailNova
sales analytics pipeline, from raw data acquisition through data
cleaning, PostgreSQL deployment, business analysis and Power BI
semantic model reconstruction.

The PostgreSQL deployment was previously tested successfully
using a separate, empty database.

## 2. Software Prerequisites

| Software | Tested Version / Configuration |
|---|---|
| Operating system | Windows x86-64 |
| Python | 3.13.1 |
| pandas | 3.1.2 |
| NumPy | 2.5.5 |
| PostgreSQL | 19.0 |
| pgAdmin | PostgreSQL database administration |
| Power BI Desktop | Import mode |
| Git | Repository version control |
| VS Code | Development environment |

Other software versions may work but have not been independently
tested.

## 3. Obtain the Dataset

Download the Superstore Dataset from:

https://www.kaggle.com/datasets/vivek468/superstore-dataset-final

The original and processed datasets are not included in this
repository because their redistribution permissions have not
been independently confirmed.

See [Data Source and Attribution](data_source.md) for details.

From the repository root, create the following directories:

```powershell
New-Item -ItemType Directory -Force data/raw
New-Item -ItemType Directory -Force data/processed
```

Place the original CSV in:

```text
data/raw/Sample - Superstore.csv
```

The expected source dataset contains 9,994 records and
21 columns.

The original CSV is read using CP1252 encoding.

## 4. Python Environment Setup

Run the following commands from the repository root:

```powershell
python --version
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python -m pip check
```

Expected dependency validation:

```text
No broken requirements found.
```

If PowerShell prevents virtual environment activation,
the Python executable can be called directly:

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

## 5. Data Exploration and Cleaning

Run the cleaning pipeline:

```powershell
python src/clean_data.py
```

The script performs the following operations:

1. Loads the original CSV.
2. Converts order and shipping dates.
3. Calculates shipping duration in calendar days.
4. Standardizes postal codes to five characters.
5. Checks missing values and duplicate Row IDs.
6. Validates financial fields.
7. Exports the cleaned dataset.
8. Reloads and verifies the exported file.
9. Reconciles revenue and profit totals.

The generated file is:

```text
data/processed/superstore_cleaned.csv
```

### Expected Validation Results

| Validation | Expected Result |
|---|---:|
| Original records | 9,994 |
| Original columns | 21 |
| Cleaned records | 9,994 |
| Cleaned columns | 22 |
| Missing values | 0 |
| Duplicate Row IDs | 0 |
| Negative shipping durations | 0 |
| Invalid postal code lengths | 0 |
| Total revenue | 2,297,200.86 |
| Total profit | 286,397.02 |
| Financial reconciliation | Passed |

Review the printed validation results before proceeding.

See [Data Cleaning Documentation](data_cleaning.md).

## 6. PostgreSQL Database Setup

Open pgAdmin and connect to a PostgreSQL server.

Create a new, empty database named:

```text
retailnova
```

If this database already contains project tables and records,
use a separate empty database for reproduction testing.

Do not overwrite an existing production database.

The project uses three database schemas:

| Schema | Purpose |
|---|---|
| staging | Cleaned source data ingestion |
| core | Normalized relational entities |
| analytics | Reusable analytical views |

### 6.1 Create Schemas and Staging Table

Open the Query Tool for the new database.

Execute these SQL files in order:

1. `sql/01_create_schemas.sql`
2. `sql/02_create_staging.sql`

### 6.2 Import the Cleaned CSV

In pgAdmin, navigate to:

Databases > retailnova > Schemas > staging > Tables > sales

Right-click the sales table and open Import/Export Data.

Configure the import:

| Setting | Value |
|---|---|
| Mode | Import |
| Filename | Absolute path to superstore_cleaned.csv |
| Format | csv |
| Encoding | UTF8 |
| Header | Yes |
| Delimiter | Comma |
| Quote | Double quote |
| Escape | Double quote |

Ensure that all 22 columns are selected in the same order
as the cleaned CSV.

The header is skipped; PostgreSQL loads fields by column
position rather than matching the source headers by name.

Start the import.

Verify the imported record count:

```sql
SELECT COUNT(*)
FROM staging.sales;
```

Expected result:

```text
9994
```

### 6.3 Create and Populate the Core Model

Execute:

3. `sql/03_create_core_tables.sql`
4. `sql/04_load_core_tables.sql`

The core tables must be empty before executing the loading script.

### 6.4 Create Analytics Views

Execute:

5. `sql/05_create_analytics_views.sql`

### 6.5 Validate the Database

Execute:

6. `sql/06_validate_data.sql`

Expected table populations:

| Table | Expected Records |
|---|---:|
| staging.sales | 9,994 |
| core.customers | 793 |
| core.orders | 5,009 |
| core.products | 1,894 |
| core.order_items | 9,994 |
| analytics.vw_sales | 9,994 |

Expected financial totals:

| Metric | Expected Value |
|---|---:|
| Revenue | 2,297,200.8603 |
| Profit | 286,397.0217 |
| Quantity | 37,873 |

All financial, row-level and referential integrity checks
should pass.

See [Database Architecture](database_architecture.md).

## 7. Business Analysis

After successful database validation, execute:

| Script | Analysis |
|---|---|
| 07_executive_kpis.sql | Executive KPIs |
| 08_sales_trends.sql | Revenue growth and seasonality |
| 09_discount_analysis.sql | Discount impact |
| 10_product_analysis.sql | Product profitability |
| 11_geographic_analysis.sql | Geographic performance |
| 12_customer_analysis.sql | Customer analytics |
| 13_shipping_analysis.sql | Shipping performance |
| 14_q4_profitability_investigation.sql | Q4 profitability decline |
| 15_binders_profitability_investigation.sql | Binders profitability investigation |

All scripts are located in the `sql/` directory.

Interpretations and business recommendations are documented in
[Business Analysis](business_analysis.md).

## 8. Power BI Semantic Model Reconstruction

Open Power BI Desktop and connect to the PostgreSQL database
using the PostgreSQL database connector.

Select Import mode.

Import the following core tables:

| PostgreSQL Table | Power BI Name |
|---|---|
| core.customers | DimCustomer |
| core.orders | DimOrder |
| core.products | DimProduct |
| core.order_items | FactSales |

Remove unnecessary fields and configure data types according
to the Power BI implementation documentation.

Customer names are not required in the reporting model.

Create the calculated calendar table, DimDate, using the
documented DAX expression.

Configure the following model relationships:

| One Side | Many Side | Join |
|---|---|---|
| DimCustomer | DimOrder | customer_id |
| DimDate | DimOrder | Date to order_date |
| DimOrder | FactSales | order_id |
| DimProduct | FactSales | product_key |

All relationships are active, one-to-many and single-direction.

Mark DimDate as a date table using the Date column.

The semantic model diagram is available at:

![RetailNova Semantic Model](../powerbi/model/semantic_model.png)

### 8.1 DAX Definitions

Recreate the calculated columns, calculated table and measures
using the following references:

- [DAX Calculated Objects](dax_calculated_objects.md)
- [DAX Measure Catalog](dax_measure_catalog.md)

The model contains:

- 63 DAX measures
- 13 measure display folders
- 4 explicit calculated columns
- 1 calculated table

All measures are stored in FactSales and organized into display
folders.

### 8.2 Report Design

Import the custom theme located at:

`powerbi/themes/retailnova_theme.json`

The report contains six analytical pages:

1. Executive Overview
2. Sales & Seasonality
3. Product & Profitability
4. Geographic Performance
5. Customer Analytics
6. Shipping & Operations

See [Power BI Implementation](powerbi_implementation.md)
for additional report design and KPI specifications.

The original PBIX is not distributed with this repository.
Report visuals must be reconstructed manually using the
documentation and available previews.

## 9. Cross-Platform KPI Validation

Compare the PostgreSQL analytical results with the Power BI
report using an unfiltered model.

| KPI | Expected Value |
|---|---:|
| Total Revenue | 2,297,200.86 |
| Total Profit | 286,397.02 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Average Order Value | 458.61 |
| Total Products | 1,894 |
| Profitable Products | 1,584 |
| Loss-Making Products | 304 |
| Break-Even Products | 6 |
| Repeat Customers | 781 |
| Repeat Customer Rate | 98.49% |
| Average Shipping Days | 3.96 |
| Shipping Compliance | 67.48% |

Financial amounts are interpreted as USD for reporting purposes.

Shipping compliance is based on illustrative dispatch targets
defined for this project, not verified contractual delivery
service levels.

## 10. Automated DAX Documentation

The repository includes two Python utilities for generating
technical documentation from exported Power BI metadata.

After obtaining the required TSV metadata exports, run:

```powershell
python src/generate_dax_catalog.py "<measures_tsv>" "docs/dax_measure_catalog.md"
```

```powershell
python src/generate_calculated_objects.py "<columns_tsv>" "<tables_tsv>" "docs/dax_calculated_objects.md"
```

Replace the placeholder paths with the actual metadata file
locations.

The expected documentation output contains 63 measures,
4 calculated columns and 1 calculated table.

The generated documentation is already included in the repository.
The original metadata exports are not required to read it.

## 11. Known Limitations

- Source dataset accuracy cannot be independently established.
- Dataset redistribution permissions remain unverified.
- CSV ingestion into PostgreSQL requires a manual import.
- Power BI objects and visuals require manual reconstruction.
- Shipping targets are illustrative operational assumptions.
- Product identity resolution is based on available source fields.
- Python validation checks primarily report results rather than
  automatically rejecting every invalid dataset.
- Business findings represent an educational retail scenario,
  not verified real-world commercial performance.
