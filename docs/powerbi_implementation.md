
# RetailNova — Power BI Implementation

## 1. Overview

The RetailNova Power BI report provides analytical insights into retail sales,
profitability, customer behavior, geographic performance, and shipping operations
across the 2014–2017 reporting period.

The report connects to a PostgreSQL database populated through a Python-based
data cleaning and transformation pipeline.

## 2. Technical Specifications

| Component | Description |
|---|---|
| Visualization tool | Microsoft Power BI Desktop |
| Data source | PostgreSQL |
| Connection mode | Import |
| Data transformation | Power Query and Python |
| Calculation language | DAX |
| Semantic model tables | 5 |
| DAX measures | 63 |
| Measure display folders | 13 |
| Analytical report pages | 6 |
| Order lines | 9,994 |
| Unique orders | 5,009 |
| Unique customers | 793 |
| Product records | 1,894 |
| Reporting period | 2014–2017 |

## 3. Semantic Model

The semantic model uses a snowflake-style dimensional structure.

| Table | Grain | Purpose |
|---|---|---|
| FactSales | One row per order line | Sales, profit, quantity, and discounts |
| DimOrder | One row per order | Order dates, geography, and shipping |
| DimCustomer | One row per customer | Customer segmentation |
| DimProduct | One row per product key | Product hierarchy |
| DimDate | One row per calendar date | Time intelligence |

### Relationships

All relationships are active, one-to-many, and use single-direction
filter propagation from the one-side to the many-side.

| One-side | Many-side | Relationship key |
|---|---|---|
| DimCustomer | DimOrder | customer_id |
| DimDate | DimOrder | Date / order_date |
| DimOrder | FactSales | order_id |
| DimProduct | FactSales | product_key |

The product surrogate key resolves cases where a source product ID is
associated with multiple product names.

## 4. DAX Measure Organization

Measures are stored in the FactSales table and organized into 13 display folders:

1. Financial Performance
2. Orders and Sales Volume
3. Customer Performance
4. Repeat Purchases
5. Customer Retention
6. Discounts and Profitability
7. Product Performance
8. Product Concentration
9. Shipping Performance
10. Shipping Compliance
11. Year-over-Year Analysis
12. Cumulative Performance
13. Geographic Performance

## 5. Report Pages

### Executive Overview
Summarizes financial performance, order activity, customer counts,
profitability trends, regional performance, and customer segment revenue.

### Sales & Seasonality
Examines annual revenue and profit, year-over-year growth, monthly
seasonality, and quarterly performance.

### Product & Profitability
Analyzes product profitability, loss-making products, discount bands,
profit erosion, and positive profit concentration.

### Geographic Performance
Evaluates regional profitability, state-level performance, and
loss-making markets using an interactive geographic visualization.

### Customer Analytics
Examines repeat purchases, annual customer retention, customer value,
and segment-level financial performance.

### Shipping & Operations
Evaluates order-to-dispatch durations, illustrative target compliance,
shipping exceptions, and monthly operational performance.

## 6. Report Design

The report uses a consistent 1600 × 900 canvas, centralized branding,
a reusable JSON theme, and standardized visual formatting.

Interactive slicers support filtering by:

- Year
- Region
- Product category
- Customer segment

Visual interactions are configured to support contextual analysis
while retaining relevant comparisons.

## 7. Business Rules and Assumptions

- Revenue and profit are presented in USD, assuming the source currency.
- Orders and customers are counted distinctly rather than by order lines.
- Product profitability is evaluated at the product-key level.
- Repeat customers have more than one distinct order within the selected period.
- Annual customer retention measures the proportion of previous-year
  customers who also purchased in the current year.
- Shipping duration represents order-to-dispatch time, not delivery time.
- Shipping targets are illustrative analytical benchmarks:

| Shipping mode | Target |
|---|---:|
| Same Day | 0 days |
| First Class | 2 days |
| Second Class | 3 days |
| Standard Class | 5 days |

These benchmarks and conditional formatting thresholds do not represent
verified contractual service-level agreements or company policies.

## 8. Validation

Power BI measures were reconciled against PostgreSQL analytical queries
and the Python data validation results.

| Metric | Validated result |
|---|---:|
| Total Revenue | $2,297,200.86 |
| Total Profit | $286,397.02 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Average Order Value | $458.61 |
| Profitable Products | 1,584 |
| Loss-Making Products | 304 |
| Break-Even Products | 6 |
| Repeat Customer Rate | 98.49% |
| Average Shipping Days | 3.96 |
| Shipping Target Compliance | 67.48% |

Report interactions were tested using year, region, category, customer
segment, and shipping mode selections.

## 9. Privacy and Data Distribution

Customer names were excluded from the Power BI semantic model.

Dataset redistribution rights have not been independently confirmed.
Therefore, the original dataset, cleaned dataset, populated PBIX file,
and report export are maintained outside the public Git repository.

The repository documents the implementation and analytical methodology
without distributing the underlying transaction-level dataset.
